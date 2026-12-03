# By George K Oliynyk @ 2026

LIB=		libimage_process
SOVER=		1
OBJS=		image_process.o
EXAMPLE=	example
EXOBJS=		example.o
SHADERS=	shaders/score.comp shaders/convolve.comp shaders/argmax.comp
SHADERHDR=	shaders.h
CFLAGS+=	-Wall -Werror -Wextra -Wformat=2 -Wjump-misses-init -Wlogical-op -Wpedantic -Wshadow -g -fPIC
LDLIBS=		-lEGL -lGLESv2

all: ${LIB}.a ${LIB}.so.${SOVER} ${EXAMPLE}

-include .depend

depend: ${SHADERHDR}
	${CC} -M ${CFLAGS} *.c > .depend

${SHADERHDR}: embed.sh ${SHADERS}
	@echo $@ depends on $?
	sh embed.sh ${SHADERS} > $@.tmp
	mv $@.tmp $@

image_process.o: ${SHADERHDR}

${LIB}.a: ${OBJS}
	@echo $@ depends on $?
	${AR} rcs $@ ${OBJS}

${LIB}.so.${SOVER}: ${OBJS}
	@echo $@ depends on $?
	${CC} ${LDFLAGS} -shared -Wl,-soname,$@ ${OBJS} -o $@ ${LDLIBS}
	ln -sf $@ ${LIB}.so

${EXAMPLE}: ${EXOBJS} ${LIB}.a
	@echo $@ depends on $?
	${CC} ${LDFLAGS} ${EXOBJS} ${LIB}.a -o $@ ${LDLIBS}

clean:
	rm -f ${LIB}.a ${LIB}.so ${LIB}.so.${SOVER} ${EXAMPLE} ${OBJS} ${EXOBJS} ${SHADERHDR} ${SHADERHDR}.tmp .depend