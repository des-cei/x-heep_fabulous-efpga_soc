// Copyright EPFL contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#include <stdio.h>
#include <stdlib.h>

#include "dma.h"
#include "core_v_mini_mcu.h"
#include "x-heep.h"
#include "csr.h"

// TEST DEFINES AND CONFIGURATION

#define TEST_DATA_SIZE 16
#define TEST_DATA_LARGE 256
#define TRANSACTIONS_N 3         // Only possible to perform one transaction at a time, others should be blocked
#define TEST_WINDOW_SIZE_DU 256 // if put at <=71 the isr is too slow to react to the interrupt


dma_trans_t trans;

int main(int argc, char *argv[])
{
    static uint32_t test_data_4B[TEST_DATA_SIZE] __attribute__((aligned(4))) = {
        0x76543210, 0xfedcba98, 0x579a6f90, 0x657d5bee, 0x758ee41f, 0x01234567, 0xfedbca98, 0x89abcdef, 0x679852fe, 0xff8252bb, 0x763b4521, 0x6875adaa, 0x09ac65bb, 0x666ba334, 0x55446677, 0x65ffba98};
    static uint32_t test_data_large[TEST_DATA_LARGE] __attribute__((aligned(4))) = {0};

    // this array will contain the even address of copied_data_4B
    uint32_t *test_addr_4B_PTR = &test_data_large[0];

    // The DMA is initialized (i.e. Any current transaction is cleaned.)
    dma_init(NULL);
    dma_config_flags_t res;
    dma_target_t tgt_src;
    dma_target_t tgt_dst;
    dma_target_t tgt_addr = {
        .ptr = (uint8_t *)test_addr_4B_PTR,
        .inc_d1_du = 1,
        .trig = DMA_TRIG_MEMORY,
    };


    // TEST MACROS
    // Print test
    printf("TEST:\n\r");
    printf("Data size: %d\n\r", TEST_DATA_SIZE);
    printf("Signed: %d\n\r", 0);
    printf("Source type size: %s\n\r", "32-bit");
    printf("Destination type size: %s\n\r", "32-bit");

    // Define data
    uint32_t src[TEST_DATA_SIZE] __attribute__((aligned(4)));
    uint32_t dst[TEST_DATA_SIZE] __attribute__((aligned(4)));
    if (TEST_DATA_SIZE <= TEST_DATA_SIZE)
        for (int i = 0; i < TEST_DATA_SIZE; i++)
            if (0 && (i % 2) == 0)
                src[i] = (uint32_t)(-test_data_4B[i]);
            else
                src[i] = (uint32_t)test_data_4B[i];

    // Init test
    tgt_src.ptr = (uint8_t *)src;
    tgt_src.inc_d1_du = 1;
    tgt_src.inc_d2_du = 0;
    tgt_src.trig = DMA_TRIG_MEMORY;
    tgt_src.type = DMA_DATA_TYPE_WORD;
    tgt_src.env = NULL;
    tgt_dst.ptr = (uint8_t *)dst;
    tgt_dst.inc_d1_du = 1;
    tgt_dst.inc_d2_du = 0;
    tgt_dst.trig = DMA_TRIG_MEMORY;
    tgt_dst.type = DMA_DATA_TYPE_WORD;
    tgt_dst.env = NULL;
    trans.src = &tgt_src;
    trans.dst = &tgt_dst;
    // trans.src_addr = &tgt_addr;
    trans.src_addr = NULL;
    trans.src_type = DMA_DATA_TYPE_WORD;
    trans.dst_type = DMA_DATA_TYPE_WORD;
    trans.size_d1_du = TEST_DATA_SIZE;
    trans.mode = DMA_TRANS_MODE_SINGLE;
    trans.win_du = 0;
    trans.sign_ext = 0;
    trans.end = DMA_TRANS_END_INTR;
    trans.dim = DMA_DIM_CONF_1D;

    // Run dma
    trans.flags = 0x0;
    res = dma_validate_transaction(&trans, DMA_ENABLE_REALIGN, DMA_PERFORM_CHECKS_INTEGRITY);
    printf("tran: %u \t%s\n\r", res, res == DMA_CONFIG_OK ? "Ok!" : "Error!");
    res = dma_load_transaction(&trans);
    printf("load: %u \t%s\n\r", res, res == DMA_CONFIG_OK ? "Ok!" : "Error!");
    res = dma_launch(&trans);
    printf("laun: %u \t%s\n\r", res, res == DMA_CONFIG_OK ? "Ok!" : "Error!");

    // Wait dma
    while (!dma_is_ready(0))
    {
        CSR_CLEAR_BITS(CSR_REG_MSTATUS, 0x8);
        if (dma_is_ready(0) == 0)
        {
            wait_for_interrupt();
        }
        CSR_SET_BITS(CSR_REG_MSTATUS, 0x8);  
    }

    // Check transaction
    for (int i = 0; i < TEST_DATA_SIZE; i++)
    {
        if (src[i] != dst[i])
        {
            printf("[%d] Expected: %x Got : %x\n\r", i, src[i], dst[i]);
        }
    }
    printf("\n\r");


    return EXIT_SUCCESS;
}
