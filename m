Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EEB606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 11:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ko6f2O7K;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IEBdr/Ae
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgh2s-0000u4-Ku; Thu, 24 Dec 2026 06:31:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgh2k-0000tR-EV
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 06:31:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgh2e-0007Xa-9t
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 06:31:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798111885;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=gr5xENrdBw2RwE6heGhLOIWKvYPbPOfKD38PXGEUfNY=;
 b=Ko6f2O7KWKuJoZMGLkCUPHChoSMxwdx3qhJyrEkuqkAXN8I2Rvm1uiyFyCnu8daBZ5zZll
 D3+NW36BhrtzGFrMRzijndPcr1bfrssowSbWmDWcEhRwTKJq88CcDkAJBtzVb7ZpFIx9VQ
 xP6YFgLFz//nLH2wMqJii9cVMrYOyUU=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-362-yXIj0lJsPEONLc_unet8sA-1; Thu, 24 Dec 2026 11:31:23 +0000
X-MC-Unique: yXIj0lJsPEONLc_unet8sA-1
X-Mimecast-MFC-AGG-ID: yXIj0lJsPEONLc_unet8sA_1798111882
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4efc287d1d4so1820485f8f.1
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 03:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798111882; x=1798716682; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gr5xENrdBw2RwE6heGhLOIWKvYPbPOfKD38PXGEUfNY=;
 b=IEBdr/AeZcfQuXlNR2kGeeAmgu5j136mybVZhZQs2AsEht9Ar3B2+LaPm/NOyXGJZd
 59CVychxp0cnBHF8YdEe3ACGxeir+MBcnBrBMZKFxTBPZfquFdS+LcuvAk1M6ZyNORxw
 1+FK3vtb4KaVItOOQBpw1148BUukJKnRJmHZkP3b9WC+6KYDRyYTDQfur5T/P2cdWoND
 YGzxyQPIcQN1Vdn5EJYFkPZh0sJPHAmrOkE5u4xfkOsZOK7uXRF24fKFM7hueMiJW0uC
 ky8h02GbkX8K8g/vDMO3+kvsK1MjlbTcOTld8/4KdrPohQahgZIX42Uh0OFvSS3O0a91
 mwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798111882; x=1798716682;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gr5xENrdBw2RwE6heGhLOIWKvYPbPOfKD38PXGEUfNY=;
 b=Dy6LWkhvrdqm0819ZL16etsp2p7cKOhUyx36nAOqs4Sb8hXd2fVvOd+Ahoi6kn6lAo
 AMTRmCWn7XoNFQUbtMdLxJgl34Sz0d9+HViS27Beb7kQar1RsyFTkRgjYNmwPyFSaOmT
 5tPTuoNa/UrKmxdVJB51fkwq92Kiwui7a9YEdwcIqQTf0dTogVu99jcIgA9gD2y8QV5z
 KuHAuHU0oH7ot02VTid8mhhNgKbsIjtmJKCdQe5g8mmHWZVG7C0btWeYC2VVuC6I0udE
 GZujk+rIm3ADWqPGwqoiUopK0Y46eJagFfSTUWHVXyJpSi0bE5ji/Z0PcwbpevbdA1BH
 ao4w==
X-Forwarded-Encrypted: i=1;
 AL+hErGeAOKSEQkhvl4GuS5oq3a1dH2aKee2KLr4Bl0Pxf6K81Pd0J0eaiBjqQx6+ZuEqz7Fp/6sG3/AxJ4q@nongnu.org
X-Gm-Message-State: AB4q+uETTn1POR+fMEbF/kJV05TfZ0+vJPtI40b8uP+hK2AFrhoYRG3n
 hV2KNGdXp/xsDk+xtUyadAc1C3pQzs45C2m4daqEET6GHMWb7pgYHvOcGHIEKoeHzTh80dhVV5c
 0v9e3ZViTIYFlXX/SaYrg3olRxiFLQR+Bc4hByJhzIkD6Qq/cnXtjU/2u
X-Gm-Gg: AZFdTZce3N2r3xFUGOwj86JhzgtXIHfzL3bQU8iIJDkHriJ/+UnutdDSoitje/h1Dad
 6a2zRkpwov7UK1khH4NpJr2IKzPzqjGiyDgn2a5PWJyDMVOt278PRzaQVcUwbZh4HzNTDHdu0ZK
 AV3nGsgYJAu6MoygLoGQckj3FiLdFvTgU/ImQVqBv+JFOM643WHLCHsGPNmLBx4v2mRohvPCibx
 U0hnNOnR9mL5/5kZ/HlLfguOiAjuQX4FvHKlzoF/aknnaZAGgg7YxxA9LwJCpEAhF+fcNLgNxd2
 h+xbn/T/ijlgJkWiWK+tvMW7p7nBDJ3jAfhZk0xtTvsGcRICZ9ENpsEI4mEnOrsbnPSzW/NsnCI
 n97B7xZsa1kKJx/Rq0wwmnTQPlaWZuu8Z/Y5kKE0/p/MbpzMtTeq/z+wUrxFnAGSukTsDEcKVUB
 ValQnoVBT2BR14i0qCc40YJhh3gQ==
X-Received: by 2002:a5d:6f04:0:b0:4ef:e29:395e with SMTP id
 ffacd0b85a97d-4effb7520a2mr14550433f8f.0.1798111882108; 
 Thu, 24 Dec 2026 03:31:22 -0800 (PST)
X-Received: by 2002:a5d:6f04:0:b0:4ef:e29:395e with SMTP id
 ffacd0b85a97d-4effb7520a2mr14550385f8f.0.1798111881691; 
 Thu, 24 Dec 2026 03:31:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef405b942dsm38491842f8f.20.2026.12.24.03.31.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 03:31:21 -0800 (PST)
Message-ID: <71d4d7ba-f46e-4033-8819-16fe675e95d0@redhat.com>
Date: Thu, 24 Dec 2026 12:31:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 22/28] hw/pci: Validate existing devices when attaching
 an IOMMU
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
 <20261215100144.3410560-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215100144.3410560-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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



On 12/15/26 11:01 AM, Tao Tang wrote:
> A PCI device registered before the IOMMU skips supports_address_space().
> Check the devices routed to the new IOMMU, including those on child
> buses, and restore the old routing if the association fails.
> 
> Keep the existing per-bus entry point and apply its routing boundary
> before checking devices. Let other users opt in to the same checks.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> ---
>  include/hw/pci/pci.h | 14 ++++++++++++
>  hw/pci/pci.c         | 52 ++++++++++++++++++++++++++++++++++++++++----
>  2 files changed, 62 insertions(+), 4 deletions(-)
> 
> diff --git a/include/hw/pci/pci.h b/include/hw/pci/pci.h
> index 359331102fd..e80c867dfa3 100644
> --- a/include/hw/pci/pci.h
> +++ b/include/hw/pci/pci.h
> @@ -877,6 +877,20 @@ int pci_iommu_unregister_iotlb_notifier(PCIDevice *dev, uint32_t pasid,
>   */
>  void pci_setup_iommu(PCIBus *bus, const PCIIOMMUOps *ops, void *opaque);
>  
> +/**
> + * pci_setup_iommu_checked: Attach an IOMMU and check existing devices
> + *
> + * @bus: the #PCIBus being updated
> + * @ops: the #PCIIOMMUOps
> + * @opaque: passed to callbacks of the @ops structure
> + * @errp: error handle
> + *
> + * Return true on success. On failure, restore the previous routing,
> + * set @errp and return false.
> + */
> +bool pci_setup_iommu_checked(PCIBus *bus, const PCIIOMMUOps *ops,
> +                             void *opaque, Error **errp);
shouldn't we always do that in pci_setup_iommu (at least if the IOMMU can be plugged after the devices)
We could imagine that arm-smmuv3 registers a specific callback that is called by pci_set_iommu. That way we wouldn't need to introduce another function

Eric

> +
>  /**
>   * pci_setup_iommu_per_bus: Initialize specific IOMMU handlers for a PCIBus
>   *
> diff --git a/hw/pci/pci.c b/hw/pci/pci.c
> index 7b6b4509e5f..a835cc05b2a 100644
> --- a/hw/pci/pci.c
> +++ b/hw/pci/pci.c
> @@ -151,14 +151,19 @@ static void pci_set_master(PCIDevice *d, bool enable)
>      d->is_master = enable; /* cache the status */
>  }
>  
> -static bool
> -pci_device_supports_iommu_address_space(PCIDevice *dev, Error **errp)
> +static bool pci_device_supports_iommu_address_space(PCIDevice *dev,
> +                                                    PCIBus *target,
> +                                                    Error **errp)
>  {
>      PCIBus *bus;
>      PCIBus *iommu_bus;
>      int devfn;
>  
>      pci_device_get_iommu_bus_devfn(dev, &iommu_bus, &bus, &devfn);
> +    /* During attachment, check only devices routed to the new IOMMU. */
> +    if (target && iommu_bus != target) {
> +        return true;
> +    }
>      if (iommu_bus && iommu_bus->iommu_ops->supports_address_space) {
>          return iommu_bus->iommu_ops->supports_address_space(bus,
>                                  iommu_bus->iommu_opaque, devfn, errp);
> @@ -1487,7 +1492,7 @@ static PCIDevice *do_pci_register_device(PCIDevice *pci_dev,
>      pci_dev->config_write = config_write;
>      bus->devices[devfn] = pci_dev;
>      pci_dev->version_id = 2; /* Current pci device vmstate version */
> -    if (!pci_device_supports_iommu_address_space(pci_dev, errp)) {
> +    if (!pci_device_supports_iommu_address_space(pci_dev, NULL, errp)) {
>          do_pci_unregister_device(pci_dev);
>          bus->devices[devfn] = NULL;
>          return NULL;
> @@ -3349,6 +3354,42 @@ void pci_setup_iommu(PCIBus *bus, const PCIIOMMUOps *ops, void *opaque)
>      bus->iommu_opaque = opaque;
>  }
>  
> +static bool pci_check_iommu_devices(PCIBus *bus, PCIBus *target, Error **errp)
> +{
> +    PCIBus *child;
> +
> +    for (int i = 0; i < ARRAY_SIZE(bus->devices); i++) {
> +        PCIDevice *dev = bus->devices[i];
> +
> +        if (dev &&
> +            !pci_device_supports_iommu_address_space(dev, target, errp)) {
> +            return false;
> +        }
> +    }
> +    QLIST_FOREACH(child, &bus->child, sibling) {
> +        if (!pci_check_iommu_devices(child, target, errp)) {
> +            return false;
> +        }
> +    }
> +    return true;
> +}
> +
> +bool pci_setup_iommu_checked(PCIBus *bus, const PCIIOMMUOps *ops,
> +                             void *opaque, Error **errp)
> +{
> +    const PCIIOMMUOps *old_ops = bus->iommu_ops;
> +    void *old_opaque = bus->iommu_opaque;
> +
> +    pci_setup_iommu(bus, ops, opaque);
> +    if (ops->supports_address_space &&
> +        !pci_check_iommu_devices(bus, bus, errp)) {
> +        bus->iommu_ops = old_ops;
> +        bus->iommu_opaque = old_opaque;
> +        return false;
> +    }
> +    return true;
> +}
> +
>  /*
>   * Similar to pci_setup_iommu(), but sets iommu_per_bus to true,
>   * indicating that the IOMMU is specific to this bus. This is used by
> @@ -3367,8 +3408,11 @@ bool pci_setup_iommu_per_bus(PCIBus *bus, const PCIIOMMUOps *ops,
>          error_setg(errp, "An iommu is already attached to this bus");
>          return false;
>      }
> -    pci_setup_iommu(bus, ops, opaque);
>      bus->iommu_per_bus = true;
> +    if (!pci_setup_iommu_checked(bus, ops, opaque, errp)) {
> +        bus->iommu_per_bus = false;
> +        return false;
> +    }
>      return true;
>  }
>  


