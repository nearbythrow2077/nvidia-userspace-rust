#include <stddef.h>
#include <stdio.h>
#include <sys/ioctl.h>
#include "nv-ioctl.h"
int main(void) {
 printf("{\"pci_size\":%zu,\"card_size\":%zu,\"card_alignment\":%zu,\"version_size\":%zu,\"card_offsets\":{\"valid\":%zu,\"pci_info\":%zu,\"gpu_id\":%zu,\"interrupt_line\":%zu,\"reg_address\":%zu,\"reg_size\":%zu,\"fb_address\":%zu,\"fb_size\":%zu,\"minor_number\":%zu,\"dev_name\":%zu},\"pci_offsets\":{\"domain\":%zu,\"bus\":%zu,\"slot\":%zu,\"function\":%zu,\"vendor_id\":%zu,\"device_id\":%zu},\"version_ioctl\":%lu,\"cards_ioctl_32\":%lu}\n",
 sizeof(nv_pci_info_t),sizeof(nv_ioctl_card_info_t),_Alignof(nv_ioctl_card_info_t),sizeof(nv_ioctl_rm_api_version_t),
 offsetof(nv_ioctl_card_info_t,valid),offsetof(nv_ioctl_card_info_t,pci_info),offsetof(nv_ioctl_card_info_t,gpu_id),offsetof(nv_ioctl_card_info_t,interrupt_line),offsetof(nv_ioctl_card_info_t,reg_address),offsetof(nv_ioctl_card_info_t,reg_size),offsetof(nv_ioctl_card_info_t,fb_address),offsetof(nv_ioctl_card_info_t,fb_size),offsetof(nv_ioctl_card_info_t,minor_number),offsetof(nv_ioctl_card_info_t,dev_name),
 offsetof(nv_pci_info_t,domain),offsetof(nv_pci_info_t,bus),offsetof(nv_pci_info_t,slot),offsetof(nv_pci_info_t,function),offsetof(nv_pci_info_t,vendor_id),offsetof(nv_pci_info_t,device_id),
 (unsigned long)_IOWR(NV_IOCTL_MAGIC,NV_ESC_CHECK_VERSION_STR,nv_ioctl_rm_api_version_t),(unsigned long)_IOWR(NV_IOCTL_MAGIC,NV_ESC_CARD_INFO,nv_ioctl_card_info_t[32]));
}
