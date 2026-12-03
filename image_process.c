/*
 *    George K Oliynyk
 *    Stevens Rocketry USLI 2027
 */

#include "image_process.h"



struct improc *improc_open(int width, int height) {

}

int improc_set_colour(struct improc *p, uint8_t r, uint8_t g, uint8_t b) {

}

int improc_process(struct improc *p, const uint8_t *rgba, int stride, struct improc_result *out) {

}

void improc_close(struct improc *p) {

}

#ifdef IMPROC_DEBUG
int improc_debug_read(struct improc *p, int stage, float *buf) {

}
#endif