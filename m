Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE83606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 11:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IIHzzDHl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H940I8EX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xghA2-0002Vx-AF; Thu, 24 Dec 2026 06:39:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgh9i-0002UQ-Gx
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 06:38:51 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgh9d-0004tM-TF
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 06:38:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798112320;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=GmmCfzSqNxe4DagBhYQOcJ0Dm0DiEP+I1OuwirjSmD4=;
 b=IIHzzDHlxxOXiCDX2ODaG4ggpWg4SUgTrCJrNZQHocUdblzrMZZISmrlJk2oCTlv4yHQCP
 vnyPtvNQNsv1qAhPH8c7/qw88cBfy1PtLbBMfdiv7fZPIi+r1YHetezKAekMCP1j1pswN5
 6qiRcfebw/Gtrtk9OZaSzcms9+6Xnlo=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-711-WzoH2pjzNdyPvBbeNqVDmg-1; Thu, 24 Dec 2026 11:38:38 +0000
X-MC-Unique: WzoH2pjzNdyPvBbeNqVDmg-1
X-Mimecast-MFC-AGG-ID: WzoH2pjzNdyPvBbeNqVDmg_1798112317
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc070a980bso14293295e9.1
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 03:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798112317; x=1798717117; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GmmCfzSqNxe4DagBhYQOcJ0Dm0DiEP+I1OuwirjSmD4=;
 b=H940I8EXcJErO6lqdRyMsqUcQvY1mrmd9qbM71w36nl4SXSX4TBLUeLQI8gCB0OsKb
 Mc4FjPvy/wYQt4SYmjSDW9HpVU/26ca3S/HTyPcI3rj4AM7fXe6K6iaEYInKfBad78O0
 JjVZwwrutHAQPjqiN9pnSBjnWID+c1DFCmpaR30JV102vatXhiMd69RBKiTf87KZ2jTc
 mJYeQWS1h/T268RE+qD0M/eOxd5C/RbjOCJ6UNS9gyQ/Bz/GZbUVIahnVUrGYs5XD+h5
 3nrdvTpN4U68bwWd2hfjxOjj4MHNHqqiKcwFutx7eDNs2Awa1V9b99ZffAPjRQjm4mPd
 HHNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798112317; x=1798717117;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GmmCfzSqNxe4DagBhYQOcJ0Dm0DiEP+I1OuwirjSmD4=;
 b=D+SY3Spv0B1AO54GvjZtn+jxKzREqQ9686nLYW4kj7oy95hTvXWeZC+m3N49QFXx3x
 X5iij/kktMy3zTb1NfKuMXU4G7AjJUeLq1usJxY+mFfqurSVegk3MqK5ayjjmNQFT8gj
 DPtg1urqxglbS8ejwu5XsCjeZUcZepbVfXVGS9t7mSyvY2StVnRn0c0xnlKua6a39fGa
 E5t4yC2Gl222IWVJC6yFhrmi6xStMHn27imuzG12WUj6YAnZ4NXPoWsIQkZNfgnBwSpY
 jqEIP7L5m9ZZe+4yV26dD4FVXozGPu0KUE/vbwOB61tIot2r/SoY3eN3XvFhQUG1QenM
 CFHg==
X-Gm-Message-State: AB4q+uEmpBafYf8nNWDadQxQSSAicXcSN9s5X3qULXQX5zoFJenh/f6V
 UVNpXT20EbtYbM0wluu2siQmDrVUhoW3+3FiR52cB/k2CAeeLp2Hj2qki65/6Wp+F13Tu62DL6R
 kedW2qn+5xDIeL4bXs+B6Wt2FEBdtBhpjWyY5b19iJw5gDuOAYxwUgXgU
X-Gm-Gg: AZFdTZfXwUu/RZrEmkBVCko9So/nrJHEagREPg85pHRUAMOScVT8yr/eEqK7yoJjuWj
 YZs8NN4IqRVv7CqqbkR0bUZZxAMX4CbdfPfG42j0CwwSL7h0UAbSH4/C7aRjszWoC980mH9T3nz
 0+2MbjfTu8B7lIzZarR5/33wf4kW6IIRkvvvDtC0xCEwTHqvQRMOmmmYNxBALouzFRciPXFjTMH
 MN+VrHHlv7sx2yGWwxceEp5ahkVyJl1nRmWNwyC5Ci51a7wqf+V7BMKhYvysEie7Qvqa9KogQ4I
 QgRGo83WMv/Wh9AzT86tt9YNHXZmVrKm5SFmDB88kM8rwoyCShKp/XiwAUZFJzJupvsSE6kJiSn
 r5Ke65POS50xL5E1SYtt87W1CrzpmJ4Pqr37hHsnB4V8fbXoN/ErQgxQT05aYD0qL/vfQh+Oput
 1NfJugxrjTHhDWl40cDd6VGk29tC0=
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id
 5b1f17b1804b1-4bdcf8e56famr161329735e9.34.1798112316972; 
 Thu, 24 Dec 2026 03:38:36 -0800 (PST)
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id
 5b1f17b1804b1-4bdcf8e56famr161329305e9.34.1798112316445; 
 Thu, 24 Dec 2026 03:38:36 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cceeb6sm34947554f8f.49.2026.12.24.03.38.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 03:38:35 -0800 (PST)
Message-ID: <9263c0d7-48e1-49ae-a848-c520dfeca3ad@redhat.com>
Date: Thu, 24 Dec 2026 12:38:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 23/28] hw/arm/smmuv3: Select sec-sid from PCI property
 and validate SECURE_IMPL
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
 <20261215101356.3430424-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215101356.3430424-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tao,

On 12/15/26 11:13 AM, Tao Tang wrote:
> Read each PCI device's sec-sid property in smmu-common and cache the
> corresponding SEC_SID in SMMUDevice::sec_sid, defaulting to Non-secure
> when the property is unset. Refresh the cached value when a replacement
> device reuses the same BDF.
> 
> Add a SMMUv3-specific compatibility check through
> PCIIOMMUOps.supports_address_space(). Reject sec-sid=secure when
> SMMU_S_IDR1.SECURE_IMPL is 0 or SMMUv3 acceleration is enabled.
> Initialize the ID registers before the parent attaches the SMMU so
> PCI can check devices registered before attachment. Use the checked
> setup path for machine-created SMMUs as well. Propagate errors through
> errp so incompatible PCI hotplug requests fail without terminating QEMU.
> 
> Typically, SEC_SID is a system-defined attribute (e.g. sideband or tied-off)
> rather than something a PCIe endpoint can freely toggle in pre-RME scenario.
> So this PCI sec-sid property is used as a static platform/testing knob to
> drive the SMMU bank selection.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> ---
>  include/hw/arm/smmu-common.h |  6 ++++++
>  hw/arm/smmu-common.c         | 39 +++++++++++++++++++++++++++++++++---
>  hw/arm/smmuv3-accel.c        |  2 +-
>  hw/arm/smmuv3.c              | 31 +++++++++++++++++++++++++++-
>  4 files changed, 73 insertions(+), 5 deletions(-)
> 
> diff --git a/include/hw/arm/smmu-common.h b/include/hw/arm/smmu-common.h
> index 076db405160..e961472370d 100644
> --- a/include/hw/arm/smmu-common.h
> +++ b/include/hw/arm/smmu-common.h
> @@ -133,6 +133,7 @@ typedef struct SMMUDevice {
>      void               *smmu;
>      PCIBus             *bus;
>      int                devfn;
> +    SMMUSecSID         sec_sid;
>      IOMMUMemoryRegion  iommu;
>      AddressSpace       as;
>      uint32_t           cfg_cache_hits;
> @@ -203,6 +204,8 @@ struct SMMUBaseClass {
>      /*< public >*/
>  
>      DeviceRealize parent_realize;
> +    bool (*validate_sec_sid)(struct SMMUState *s, SMMUSecSID sec_sid,
> +                            int bus_num, int devfn, Error **errp);
>  
>  };
>  
> @@ -220,6 +223,9 @@ SMMUPciBus *smmu_get_sbus(SMMUState *s, PCIBus *bus);
>  /* Initialize SMMUDevice handle associated to a SMMUPciBus */
>  void smmu_init_sdev(SMMUState *s, SMMUDevice *sdev, PCIBus *bus, int devfn);
>  
> +bool smmu_supports_address_space(PCIBus *bus, void *opaque, int devfn,
> +                                Error **errp);
> +
>  static inline bool smmu_sec_sid_is_secure(SMMUSecSID sec_sid)
>  {
>      return sec_sid == SMMU_SEC_SID_S;
> diff --git a/hw/arm/smmu-common.c b/hw/arm/smmu-common.c
> index beff5d6288b..d7e5fa73fa4 100644
> --- a/hw/arm/smmu-common.c
> +++ b/hw/arm/smmu-common.c
> @@ -21,6 +21,7 @@
>  #include "exec/target_page.h"
>  #include "hw/core/cpu.h"
>  #include "hw/pci/pci_bridge.h"
> +#include "hw/pci/pci_device.h"
>  #include "hw/core/qdev-properties.h"
>  #include "qapi/error.h"
>  #include "qemu/jhash.h"
> @@ -1031,14 +1032,41 @@ SMMUPciBus *smmu_find_smmu_pcibus(SMMUState *s, uint8_t bus_num)
>      return NULL;
>  }
>  
> +static SMMUSecSID smmu_parse_pci_sec_sid(PCIDevice *pdev)
> +{
> +    if (!pdev || !pdev->sec_sid ||
> +        !strcmp(pdev->sec_sid, "non-secure")) {
> +        return SMMU_SEC_SID_NS;
> +    }
> +
> +    assert(!strcmp(pdev->sec_sid, "secure"));
> +    return SMMU_SEC_SID_S;
> +}
> +
> +bool smmu_supports_address_space(PCIBus *bus, void *opaque, int devfn,
> +                                Error **errp)
> +{
> +    SMMUState *s = opaque;
> +    SMMUBaseClass *sbc = ARM_SMMU_GET_CLASS(s);
> +    int bus_num = pci_bus_num(bus);
> +    PCIDevice *pdev = pci_find_device(bus, bus_num, devfn);
> +    SMMUSecSID sec_sid = smmu_parse_pci_sec_sid(pdev);
> +
> +    return !sbc->validate_sec_sid ||
> +           sbc->validate_sec_sid(s, sec_sid, bus_num, devfn, errp);
> +}
> +
>  void smmu_init_sdev(SMMUState *s, SMMUDevice *sdev, PCIBus *bus, int devfn)
>  {
>      static unsigned int index;
>      g_autofree char *name = g_strdup_printf("%s-%d-%d", s->mrtypename, devfn,
>                                              index++);
> +    PCIDevice *pdev = pci_find_device(bus, pci_bus_num(bus), devfn);
I am afraid using the bus number at this location is unsafe.

See the comment before smmu_find_smmu_pcibus():

"At the time the SMMUPciBus is created (smmu_find_add_as), the bus
 numbers may not be always initialized yet."

That's why it is not used anywhere here. 

> +
>      sdev->smmu = s;
>      sdev->bus = bus;
>      sdev->devfn = devfn;
> +    sdev->sec_sid = smmu_parse_pci_sec_sid(pdev);
>  
>      memory_region_init_iommu(&sdev->iommu, sizeof(sdev->iommu),
>                               s->mrtypename, OBJECT(s), name, UINT64_MAX);
> @@ -1064,18 +1092,23 @@ static AddressSpace *smmu_find_add_as(PCIBus *bus, void *opaque, int devfn)
>  {
>      SMMUState *s = opaque;
>      SMMUPciBus *sbus = smmu_get_sbus(s, bus);
> -    SMMUDevice *sdev;
> +    SMMUDevice *sdev = sbus->pbdev[devfn];
>  
> -    sdev = sbus->pbdev[devfn];
>      if (!sdev) {
>          sdev = sbus->pbdev[devfn] = g_new0(SMMUDevice, 1);
>          smmu_init_sdev(s, sdev, bus, devfn);
> +    } else {
> +        /* A replacement device at the same BDF may have a new SEC_SID. */
> +        PCIDevice *pdev = pci_find_device(bus, pci_bus_num(bus), devfn);
> +
> +        sdev->sec_sid = smmu_parse_pci_sec_sid(pdev);
>      }
>  
>      return &sdev->as;
>  }
>  
>  static const PCIIOMMUOps smmu_ops = {
> +    .supports_address_space = smmu_supports_address_space,
>      .get_address_space = smmu_find_add_as,
>  };
>  
> @@ -1171,7 +1204,7 @@ static void smmu_base_realize(DeviceState *dev, Error **errp)
>                  return;
>              }
>          } else {
> -            pci_setup_iommu(pci_bus, s->iommu_ops, s);
> +            pci_setup_iommu_checked(pci_bus, s->iommu_ops, s, errp);
here is the reason you exported it.

By the way I don't understand that check. I though we needed to check the devices only on the arm-smmuv3 case, which is the smmu_per_bus case.


>          }
>          return;
>      }
> diff --git a/hw/arm/smmuv3-accel.c b/hw/arm/smmuv3-accel.c
> index 6fac9420cdf..5a0a689ebc9 100644
> --- a/hw/arm/smmuv3-accel.c
> +++ b/hw/arm/smmuv3-accel.c
> @@ -899,7 +899,7 @@ static bool smmuv3_accel_supports_as(PCIBus *bus, void *opaque, int devfn,
>          }
>          return false;
>      }
> -    return true;
> +    return smmu_supports_address_space(bus, opaque, devfn, errp);
why do you need that change. I though accel smmu was not supporting secure mode.

>  }
>  /*
>   * Find or add an address space for the given PCI device.
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 1fd2bed0f23..eda4b67105e 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1434,6 +1434,32 @@ static inline bool smmu_hw_secure_implemented(SMMUv3State *s)
>      return FIELD_EX32(s->bank[SMMU_SEC_SID_S].idr[1], S_IDR1, SECURE_IMPL);
>  }
>  
> +static bool smmuv3_validate_sec_sid(SMMUState *bs, SMMUSecSID sec_sid,
> +                                    int bus_num, int devfn, Error **errp)
> +{
> +    SMMUv3State *s = ARM_SMMUV3(bs);
> +
> +    if (!smmu_sec_sid_is_secure(sec_sid)) {
> +        return true;
> +    }
> +
> +    if (s->accel) {
> +        error_setg(errp, "PCI device %02x:%02x.%x: sec-sid=secure "
> +                   "is not supported with SMMUv3 acceleration",
> +                   bus_num, PCI_SLOT(devfn), PCI_FUNC(devfn));
> +        return false;
> +    }
> +
> +    if (!smmu_hw_secure_implemented(s)) {
> +        error_setg(errp, "PCI device %02x:%02x.%x: sec-sid=secure "
> +                   "requires S_IDR1.SECURE_IMPL=1",
> +                   bus_num, PCI_SLOT(devfn), PCI_FUNC(devfn));
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
>  static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>  {
>      SMMUState *bs = ARM_SMMU(s);
> @@ -2392,6 +2418,8 @@ static void smmu_realize(DeviceState *d, Error **errp)
>          }
>      }
>  
> +    /* PCI may check existing devices against S_IDR1 during attachment. */
> +    smmuv3_init_id_regs(s);
this looks weird to have the SMMU state initialized before the parent

>      c->parent_realize(d, &local_err);
>      if (local_err) {
>          error_propagate(errp, local_err);
> @@ -2408,7 +2436,6 @@ static void smmu_realize(DeviceState *d, Error **errp)
>      sysbus_init_mmio(dev, &sys->iomem);
>  
>      smmu_init_irq(s, dev);
> -    smmuv3_init_id_regs(s);
>  }
>  
>  static const VMStateDescription vmstate_smmuv3_queue = {
> @@ -2522,6 +2549,7 @@ static void smmuv3_class_init(ObjectClass *klass, const void *data)
>      DeviceClass *dc = DEVICE_CLASS(klass);
>      ResettableClass *rc = RESETTABLE_CLASS(klass);
>      SMMUv3Class *c = ARM_SMMUV3_CLASS(klass);
> +    SMMUBaseClass *sbc = ARM_SMMU_CLASS(klass);
>  
>      dc->vmsd = &vmstate_smmuv3;
>      resettable_class_set_parent_phases(rc, NULL, NULL, smmu_reset_exit,
> @@ -2531,6 +2559,7 @@ static void smmuv3_class_init(ObjectClass *klass, const void *data)
>      device_class_set_props(dc, smmuv3_properties);
>      dc->hotpluggable = false;
>      dc->user_creatable = true;
> +    sbc->validate_sec_sid = smmuv3_validate_sec_sid;
>  
>      object_class_property_set_description(klass, "accel",
>          "Enable SMMUv3 accelerator support. Allows host SMMUv3 to be "

Eric


