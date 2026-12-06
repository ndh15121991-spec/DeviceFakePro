TARGET := iphone:clang:latest:15.0
ARCHS = arm64
THEOS_PACKAGE_SCHEME = rootless
include $(THEOS)/makefiles/common.mk
APPLICATION_NAME = DeviceFakePro
DeviceFakePro_FILES = main.m
DeviceFakePro_FRAMEWORKS = UIKit
DeviceFakePro_CFLAGS = -fobjc-arc
DeviceFakePro_RESOURCE_DIRS = Resources
include $(THEOS_MAKE_PATH)/application.mk
