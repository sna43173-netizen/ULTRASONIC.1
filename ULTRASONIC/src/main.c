#include <stdbool.h>
#include <stm8s.h>
#include "main.h"
#include "milis.h"
#include "delay.h"
#include "uart1.h"
#include <stdio.h>
#define ECHO_PORT GPIOD
#define ECHO_PIN GPIO_PIN_4
#define TRIG_PORT GPIOB
#define TRIG_PIN GPIO_PIN_6


// Nucleo Kit
#ifdef STM8S208
#define LED_PORT GPIOC
#define LED_PIN  GPIO_PIN_5
#define BTN_PORT GPIOE
#define BTN_PIN  GPIO_PIN_4
#endif


void init(void)
{
    CLK_HSIPrescalerConfig(CLK_PRESCALER_HSIDIV1);      // taktovani MCU na 16MHz
    init_milis();
    init_uart1();

    GPIO_Init(TRIG_PORT, TRIG_PIN, GPIO_MODE_OUT_PP_LOW_SLOW);
    GPIO_Init(ECHO_PORT, ECHO_PIN, GPIO_MODE_IN_FL_NO_IT);

    TIM2_TimeBaseInit(TIM2_PRESCALER_16, 0xFFFF);   //TIM2 číta po 1us
    TIM2_Cmd(ENABLE);
}


int main(void)
{
  
    uint32_t time = 0;
    uint16_t time_rise = 0;
    uint16_t time_fall = 0;
    uint16_t time_echo;

    init();

    while (1) {
        if (milis() - time > 1000 ) {
            time = milis();

            //Trigger pulse:
            HIGH(TRIG);
            delay_us(12);
            LOW(TRIG);

            //čekam na nabežnou hranu
            while (READ(ECHO) == 0);
            time_rise = TIM2_GetCounter();

            //čekam na sestupnou hranu
            while (READ(ECHO) == 1);
            time_fall = TIM2_GetCounter();

            time_echo = time_fall - time_rise;

            printf("cas: %u; vzdalenost: %u mm\n", time_echo, (uint16_t) (343L * time_echo /2000));
        }
    }
}

/*-------------------------------  Assert -----------------------------------*/
#include "__assert__.h"
