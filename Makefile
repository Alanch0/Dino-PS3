# Dino Runner PS3 - requiere ps3toolchain + PSL1GHT + SDL para PSL1GHT
ifeq ($(strip $(PSL1GHT)),)
$(error "Define PSL1GHT, p.ej: export PSL1GHT=$$PS3DEV")
endif
include $(PSL1GHT)/ppu_rules

TARGET   := dino
SOURCES  := source
TITLE    := Dino Runner
APPID    := DINO00001
CONTENTID:= UP0001-$(APPID)_00-0000000000000000
CXXFILES := $(wildcard source/*.cpp)
OBJS     := $(CXXFILES:.cpp=.o)

CXXFLAGS += -O2 -Wall -I$(PORTLIBS)/include -I$(PORTLIBS)/include/SDL2
LDFLAGS  += -L$(PORTLIBS)/lib
LIBS     := -lSDL2 -lrt -llv2 -lsysutil -lio -laudio -lm

all: $(TARGET).pkg

$(TARGET).elf: $(OBJS)
	$(CXX) $(OBJS) $(LDFLAGS) $(LIBS) -o $@

%.pkg: %.self
	$(SFO) --title "$(TITLE)" --appid "$(APPID)" -f $(SFOXML) $(BUILDDIR)/sfo.sfo
	$(PKG) --contentid $(CONTENTID) $(BUILDDIR)/pkg/ $@

clean:
	rm -f $(OBJS) $(TARGET).elf $(TARGET).self $(TARGET).pkg
