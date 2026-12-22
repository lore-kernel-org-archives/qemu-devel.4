Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77E7606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DHDzF6F4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Xqg4gJdz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg1xA-0003yW-6G; Tue, 22 Dec 2026 10:39:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xg1x8-0003xu-Bj
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:39:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xg1x6-0007kn-Ef
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:39:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797953939;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=ZE3jFU9UZxSTIbLoM+XEF3qBly8XRcv3FgTc3PsJCls=;
 b=DHDzF6F4jyjdE+wBwyhNtTfLYV52QmlE6EiRgMggCJN8K5x/HX2RcvycgKFIBiKE7Stl3S
 a6ab0uQGKm4OnLuqkMa/3kpKun9u88Bm2dYOSPiDCCsGe8UDDwVTHRmXFxNvjgZ5SEPKzx
 peZ56xKVnNY3n3+eVVtCeJV/MFBNe40=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-657-TvW_pPJ6PwSSzCO6sWe6Cw-1; Tue, 22 Dec 2026 15:38:56 +0000
X-MC-Unique: TvW_pPJ6PwSSzCO6sWe6Cw-1
X-Mimecast-MFC-AGG-ID: TvW_pPJ6PwSSzCO6sWe6Cw_1797953935
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bdb38a4f5eso7637715e9.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 07:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797953935; x=1798558735; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZE3jFU9UZxSTIbLoM+XEF3qBly8XRcv3FgTc3PsJCls=;
 b=Xqg4gJdzNAotj1RgvuRr53z53duO7LFwH9lyRgpmGeu7td09yHnBABwxKx+pyLgwtL
 zFiPWAwui3ArxXUgfmnnFuhw/arVoVA6UaMKHP7BUDhPAUqodVLhTLOPj8wOusmFOJbz
 f1ULGwxga6KXJAyvXajeSBDEdAxZM/l3YoPn6zqLLImsGYAHPqvFtJnGz0WX5pkrkks2
 XfHd9mo2+nh0WdkVHXOL+dyyTYWbyaNBWgm36S0eKgklnSJvSb/Fur8bh2i9DReOsKOy
 CrwGiSm92CpoViGEMcRiQLQY55tbFAAukqrUFJkJjYp3e+ky6+v/tt4Xgi89BhKyF/nx
 xKyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797953935; x=1798558735;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZE3jFU9UZxSTIbLoM+XEF3qBly8XRcv3FgTc3PsJCls=;
 b=O+NwIFKWnxiKaymqYMZ2ajsCQEuY0ltIbyaZeyo0Opb3NoSn8Iq0qkBcEOM1Z70Cyp
 KVBFEgWJiYI26+FxozA3hx2AZCWZc5dIoHqKlwm4dxJ0hX6djiRPE3HuxKyswGQKv+9F
 k3IBIemM78hhvAKHNYQ3cmShp/l76TElZ+DEyaOYFc5HpEQOdn/z1BGPCR70G0duqUWe
 Xhl2MXN2hZiA7t7gBTqsGF26RNuJl/PeBiOHEGkS9BA3HvU1MSHdygf/g4ZYqDwUB6ES
 w7jefcjpBqEYz35qpq7H3UE/tANMxG5TQwrhG9Z+3Pi4IfUOuoHIBeYa2C2qvkKaqi1A
 YSNw==
X-Forwarded-Encrypted: i=1;
 AL+hErHlQdDEpaAcTJTLZIr3bsPki0FrQeeOUtuf+2qw3xSv4E4KELhb3ZI54QRgaVqpWiErHbvGAD3PWV3V@nongnu.org
X-Gm-Message-State: AB4q+uG6hMNS2/IzHeBsrxg2Ml3Z2x4gm8tOgsqZorVN64qYFqXYpOfa
 /dF9CqC2XwGVzX++kvnA9BX7dLkgSzhzY3vZkNMu3cTXmNjC3WjYzDN4jSmL1a5Tv4CAgRarP1Y
 klgvX2dt7MPw5HPrYc89hYHloNX8h2k67UPzGQ+ZY5cYxej3JSf/pUz/d
X-Gm-Gg: AZFdTZfzbV6gfxqp7ac4vemg13Fzl9YkGjpw6JS/SOTKtCV4OnKp5w4Qy0/Ag2bfxdb
 NhXuORPTpnsynBUpeJoju9M867gRKVW5UeWN7aORAG1WiRWdJ1YPe4FNafJU5biIjCzIomorb7M
 yURCVKXLUTuV0KBFDGfZ6FyYYJnWwWMbOYfFEPFEQllGcdP35/023n+lMnWKNqumc7oBL66TJC1
 xxbu++Zc4eFPxlh+Dbl2lHPyDT6YBsvI+sflgYT/SHqBSmELJvl1bOFV6G57S+wM9PF8P1LwikM
 XdhuWrHvT77vUXieyIjrg7hiKZRDlimZzyfU1DMSfpLNCTKl1TpEe9jeTx6h8z9sO9Uc7ZfFPOp
 huxiuzlR/zD5vDBNXVXU40wKHdzrN4U+ae0Z7smWmsY8Jtiv49BzEfPbN0SPmCzMNCmhmsZ4uto
 2sZEMR4HvBLiAyeiSopgNd4XtDBQ==
X-Received: by 2002:a05:600c:870e:b0:4bd:8248:bb01 with SMTP id
 5b1f17b1804b1-4bdcf8ce606mr44261945e9.20.1797953935320; 
 Tue, 22 Dec 2026 07:38:55 -0800 (PST)
X-Received: by 2002:a05:600c:870e:b0:4bd:8248:bb01 with SMTP id
 5b1f17b1804b1-4bdcf8ce606mr44261505e9.20.1797953934837; 
 Tue, 22 Dec 2026 07:38:54 -0800 (PST)
Received: from ?IPV6:2001:861:3f15:4310:2072:4859:bb20:939e?
 ([2001:861:3f15:4310:2072:4859:bb20:939e])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdadf61d5esm308672945e9.0.2026.12.22.07.38.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 07:38:54 -0800 (PST)
Message-ID: <957b69eb-113b-49fc-b437-9acc90ecdcfc@redhat.com>
Date: Tue, 22 Dec 2026 16:38:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] ppc/spapr: Preserve VFIO MSI-X shadow and
 unmap/remap BARs across EEH reset
To: Narayana Murty N <nnmlinux@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261222111852.22209-1-nnmlinux@linux.ibm.com>
 <20261222111852.22209-3-nnmlinux@linux.ibm.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261222111852.22209-3-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 12:18, Narayana Murty N wrote:
> Prepare VFIO PCI devices before a pSeries EEH hot or fundamental PE
> reset without destroying the MSI-X state that the guest needs to
> recover interrupts.
> 
> On pSeries with vfio-no-msix-emulation=true, QEMU maintains the MSI-X
> messages used by ibm,change-msi in its software shadow. The Linux EEH
> recovery sequence does not necessarily issue ibm,change-msi again.
> Preserve the shadow by avoiding msix_reset(). Clear only MSI-X Enable in
> Message Control using QEMU's cached config word and write it through
> pci_host_config_write_common() to release the host irqfds cleanly.
> 
> Before initiating the reset, release all direct mmap BAR subregions
> using vfio_region_unmap() so that MMIO accesses during the reset window
> fall back to the VFIO region read/write path.
> 
> After a successful ibm,configure-pe RTAS call (VFIO_EEH_PE_CONFIGURE),
> recreate direct BAR mmaps with vfio_region_mmap() for any unmapped
> regions.
> 
> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
> ---
>   hw/ppc/spapr_pci_vfio.c | 115 +++++++++++++++++++++++++++++++---------
>   1 file changed, 91 insertions(+), 24 deletions(-)
> 
> diff --git a/hw/ppc/spapr_pci_vfio.c b/hw/ppc/spapr_pci_vfio.c
> index a748a0bf4c..9257be3c4b 100644
> --- a/hw/ppc/spapr_pci_vfio.c
> +++ b/hw/ppc/spapr_pci_vfio.c
> @@ -32,6 +32,8 @@
>    * Interfaces for IBM EEH (Enhanced Error Handling)
>    */
>   #ifdef CONFIG_VFIO_PCI
> +#include "hw/vfio/pci.h"
> +
>   static bool vfio_eeh_container_ok(VFIOLegacyContainer *container)
>   {
>       /*
> @@ -233,47 +235,74 @@ int spapr_phb_vfio_eeh_get_state(SpaprPhbState *sphb, int *state)
>       return RTAS_OUT_SUCCESS;
>   }
>   
> -static void spapr_phb_vfio_eeh_clear_dev_msix(PCIBus *bus,
> -                                              PCIDevice *pdev,
> -                                              void *opaque)
> +static void spapr_phb_vfio_eeh_prepare_dev(PCIBus *bus,
> +                                           PCIDevice *pdev,
> +                                           void *opaque)
>   {
> -    /* Check if the device is VFIO PCI device */
> +    VFIOPCIDevice *vdev;
> +    uint16_t flags;
> +    int i;
> +
>       if (!object_dynamic_cast(OBJECT(pdev), "vfio-pci")) {
>           return;
>       }
>   
> +    vdev = VFIO_PCI_DEVICE(pdev);
> +
>       /*
> -     * The MSIx table will be cleaned out by reset. We need
> -     * disable it so that it can be reenabled properly. Also,
> -     * the cached MSIx table should be cleared as it's not
> -     * reflecting the contents in hardware.
> +     * Direct BAR mmap access is not reliable while the PE is in an error
> +     * state or undergoing reset. Release the mmap-backed subregions before
> +     * changing MSI-X state so that BAR accesses fall back to the VFIO
> +     * region read/write path during the reset window.
>        */
> -    if (msix_enabled(pdev)) {
> -        uint16_t flags;
> -
> -        flags = pci_host_config_read_common(pdev,
> -                                            pdev->msix_cap + PCI_MSIX_FLAGS,
> -                                            pci_config_size(pdev), 2);
> -        flags &= ~PCI_MSIX_FLAGS_ENABLE;
> -        pci_host_config_write_common(pdev,
> -                                     pdev->msix_cap + PCI_MSIX_FLAGS,
> -                                     pci_config_size(pdev), flags, 2);
> +    for (i = 0; i < PCI_ROM_SLOT; i++) {
> +        vfio_region_unmap(&vdev->bars[i].region);
>       }
>   
> -    msix_reset(pdev);
> +    if (!msix_enabled(pdev)) {
> +        return;
> +    }
> +
> +    /*
> +     * Disable MSI-X by clearing the Enable bit in the MSI-X Message
> +     * Control register.  We use the cached config value to avoid a
> +     * config-space read while the PE may still be frozen.
> +     *
> +     * Writing through pci_host_config_write_common() causes VFIO to:
> +     *   - release the active MSI-X vector eventfds,
> +     *   - remove the KVM irqchip routes,
> +     *   - disable the VFIO MSIX_IRQ_INDEX,
> +     * so that the subsequent MSI-X Enable write from the guest driver
> +     * is seen as a clean disabled-to-enabled transition and all
> +     * vectors are re-armed through vfio_msix_vector_do_use().
> +     *
> +     * Do NOT call msix_reset() here.  On pSeries, QEMU's MSI-X table
> +     * is a software shadow populated by the ibm,change-msi RTAS call.
> +     * The EEH recovery sequence does not necessarily re-issue
> +     * ibm,change-msi, so the shadow contains the only copy of the
> +     * message addresses and data that Linux EEH will restore.
> +     * msix_reset() would zero those shadow entries, leaving
> +     * vfio_msix_enable() with no vectors to pass to
> +     * vfio_msix_vector_do_use() and the device would never recover
> +     * interrupts.
> +     */
> +    flags = pci_get_word(pdev->config + pdev->msix_cap + PCI_MSIX_FLAGS);
> +    flags &= ~PCI_MSIX_FLAGS_ENABLE;
> +    pci_host_config_write_common(pdev,
> +                                 pdev->msix_cap + PCI_MSIX_FLAGS,
> +                                 pci_config_size(pdev), flags, 2);
>   }
>   
> -static void spapr_phb_vfio_eeh_clear_bus_msix(PCIBus *bus, void *opaque)
> +static void spapr_phb_vfio_eeh_prepare_bus(PCIBus *bus, void *opaque)
>   {
> -       pci_for_each_device_under_bus(bus, spapr_phb_vfio_eeh_clear_dev_msix,
> -                                     NULL);
> +    pci_for_each_device_under_bus(bus, spapr_phb_vfio_eeh_prepare_dev, NULL);
>   }
>   
>   static void spapr_phb_vfio_eeh_pre_reset(SpaprPhbState *sphb)
>   {
> -       PCIHostState *phb = PCI_HOST_BRIDGE(sphb);
> +    PCIHostState *phb = PCI_HOST_BRIDGE(sphb);
>   
> -       pci_for_each_bus(phb->bus, spapr_phb_vfio_eeh_clear_bus_msix, NULL);
> +    pci_for_each_bus(phb->bus, spapr_phb_vfio_eeh_prepare_bus, NULL);
>   }
>   
>   int spapr_phb_vfio_eeh_reset(SpaprPhbState *sphb, int option)
> @@ -305,6 +334,42 @@ int spapr_phb_vfio_eeh_reset(SpaprPhbState *sphb, int option)
>       return RTAS_OUT_SUCCESS;
>   }
>   
> +static void spapr_phb_vfio_eeh_post_configure_dev(PCIBus *bus,
> +                                                  PCIDevice *pdev,
> +                                                  void *opaque)
> +{
> +    VFIOPCIDevice *vdev;
> +    int i;
> +
> +    if (!object_dynamic_cast(OBJECT(pdev), "vfio-pci")) {
> +        return;
> +    }
> +
> +    vdev = VFIO_PCI_DEVICE(pdev);
> +
> +    for (i = 0; i < PCI_ROM_SLOT; i++) {
> +        VFIORegion *region = &vdev->bars[i].region;
> +
> +        if (region->nr_mmaps && !region->mmaps[0].mmap) {
> +            vfio_region_mmap(region);


I would check the returned error.

C.


> +        }
> +    }
> +}
> +
> +static void spapr_phb_vfio_eeh_post_configure_bus(PCIBus *bus, void *opaque)
> +{
> +    pci_for_each_device_under_bus(bus,
> +                                  spapr_phb_vfio_eeh_post_configure_dev,
> +                                  NULL);
> +}
> +
> +static void spapr_phb_vfio_eeh_post_configure(SpaprPhbState *sphb)
> +{
> +    PCIHostState *phb = PCI_HOST_BRIDGE(sphb);
> +
> +    pci_for_each_bus(phb->bus, spapr_phb_vfio_eeh_post_configure_bus, NULL);
> +}
> +
>   int spapr_phb_vfio_eeh_configure(SpaprPhbState *sphb)
>   {
>       int ret;
> @@ -314,6 +379,8 @@ int spapr_phb_vfio_eeh_configure(SpaprPhbState *sphb)
>           return RTAS_OUT_PARAM_ERROR;
>       }
>   
> +    spapr_phb_vfio_eeh_post_configure(sphb);
> +
>       return RTAS_OUT_SUCCESS;
>   }
>   


