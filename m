Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DDD606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iYAQ/Fya;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fU+46yqY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPAK-0003tX-E8; Wed, 23 Dec 2026 11:26:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgP9x-0003rt-EA
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:25:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgP9t-00081z-RA
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:25:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798043137;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=V4hbzhmcTdvF1vVJBDH3yS0HdipEn4HviKcz94RFlJ0=;
 b=iYAQ/FyaN2odCvp+VGPrUoqOvN1DrAroAvdKBddRsuK50r5jyUpuvlytaRl0bIHXdE24y2
 K5YyDdrIOeglZGbx+gTijdTaNjg3Tg0sLUabC/2Jl0THM/c8402It5kKN/XTu7Ph7EDAXG
 cwYun6Co/MvAdMPX2wrt2RSlZUYNfh4=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-175-Whig_rDeMTiMdSAqNu4VVg-1; Wed, 23 Dec 2026 16:25:34 +0000
X-MC-Unique: Whig_rDeMTiMdSAqNu4VVg-1
X-Mimecast-MFC-AGG-ID: Whig_rDeMTiMdSAqNu4VVg_1798043133
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4e4c519bb9cso1708661f8f.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 08:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798043133; x=1798647933; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=V4hbzhmcTdvF1vVJBDH3yS0HdipEn4HviKcz94RFlJ0=;
 b=fU+46yqYSSVonYhZj6ujhl/a0dl1NosFQTH+V/c6tI8UPv8jSZrbOwMJ45xNKQA176
 eirOOBYKcVMnnMUhLLicQ8YDvdsN2AI1jmv5FZat48aSD953CbKgBlGdyRtwwsvCLl0C
 Zcxrk5braRDB2MDxIsPeotXxG6PslSRkrwVGbHKeflXAft55xb5veAeTyoaOA9LV8lXn
 j2NlmCUM/AvVOICVv7PeulJAxynNvIOJ0eMMC5uYwAiQY510N9qkAEAQXINFKBuEHeVH
 bRvdfFKK0mVO3vwmaL4d1zoMO/zZWxCaoRD61PbRiHIWeIIt+8T0JaJ7H75k9wfb+Vln
 GxZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798043133; x=1798647933;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V4hbzhmcTdvF1vVJBDH3yS0HdipEn4HviKcz94RFlJ0=;
 b=cAKLXrs7FDZlekuJgdOJUUY5Zr8s9Ud3fM1hFaFcde5a/39stJZ39fg9kbb1SQ8gDE
 lSca8EFOb7WZAJcnIMcaRF3EaR/tGqMid20vgW09dERd+slemHJ6BZfx7mflr1s0VUA2
 3KgOVLlNa7EPpEzexsvarVoTM7JWcl0WR1WZhOUDw55e3hkVl/Iy5E1A/8DtCtsrzOZX
 9rnlW8GVeWh1NFCd9OsaJwX5K9YbUDQ5ADSvRaX1FNLjtXayauGInCfeKkxttXiP0TBq
 BmzD0bJLqrzztgmX3WQaS+CFRf8l9o9jR9XvmLCqcn8YbvoYk+ADGbeqQG9z/NTSEzAw
 iMjg==
X-Forwarded-Encrypted: i=1;
 AL+hErHX76bd7UCV7MDXJcSUrWd+/1Y6Awkl+r8qfLanDx7EDDH3A6kJl9uQdhx9mnmUTQ22nPOCc4frMW/J@nongnu.org
X-Gm-Message-State: AB4q+uGOtaAVjFxZdvNuwH8Zo1rB2DgYy+rqBD7nUYaNpUEdw7Nu1nU3
 s6enFoUIlw/oX9B31Ji5bCPiTUm3ViNwcfr8uUq/3uIzH3t9Fc7VxiPAHODunlITGYBtxb1ALiL
 PbaJlVKXnlBXaOMDUSuTFl6w8btydWPI33q5UZ/JuybcI+BL5hX9PZKtz
X-Gm-Gg: AZFdTZc0qLn1J5yLvNmbSpjw5fS9+Z/zJYyglmyrOmuFB6khFBTvvoVKim+KZgV+yVH
 ZDN47vZHHTClvv89rf59REpQQ0NS8k5eb97zH7lAIW3ILKUHHPKnKIe1K52n/zxth1C96A0amLL
 Q1BnecrZV5tOGUu5jo8woXNEHaJ8iUe8XNH6mgkYCiI4hWskdwbtRT1wWGycXtYuTYCdbeN1nJH
 zR2+OHwCNPwtZE26eG5F9LLUFBau1z50wOCe6T1mXtgB6wZf4D3B6J4+saoVgekL3UJLnC5WaNQ
 2ZoCubh540+4pKUgohAm9EwRU0yGpVPfDjykmdraI9MS0coEZyfzpATcxn+EyO++KvyAn8lygkY
 BoPySF3Sx2txUusFXlHm8exn/omsaOQMBwKyN17xRHicRu8fxVcT2Dh71ON48KzYw5KmqkeEk4d
 Au0bUenInjb5/t8jV0EN1fEpd+Cw==
X-Received: by 2002:a05:600c:8692:b0:4bd:d4b4:caf with SMTP id
 5b1f17b1804b1-4bdd522ffa5mr53645065e9.11.1798043133369; 
 Wed, 23 Dec 2026 08:25:33 -0800 (PST)
X-Received: by 2002:a05:600c:8692:b0:4bd:d4b4:caf with SMTP id
 5b1f17b1804b1-4bdd522ffa5mr53644675e9.11.1798043132818; 
 Wed, 23 Dec 2026 08:25:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46c0163sm275671575e9.3.2026.12.23.08.25.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 08:25:32 -0800 (PST)
Message-ID: <17625ecc-5638-4227-88fc-2ab2c8633e1d@redhat.com>
Date: Wed, 23 Dec 2026 17:25:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 21/28] hw/pci: Add sec-sid property to PCIDevice
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
 <20261215100056.3409411-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215100056.3409411-1-tangtao1634@phytium.com.cn>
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



On 12/15/26 11:00 AM, Tao Tang wrote:
> Arm SMMUv3 uses a SEC_SID (StreamID Security state) to determine the
> security state of the programming interface that controls a transaction.
> The architecture explicitly states that the association between a device
> and its SEC_SID is a system-defined property, not something derived from
> the physical address space.
> 
> We need a way to represent this system-defined SEC_SID for PCI devices
> if we want to implement SMMU's Secure state. So that SMMUv3 can select
> the correct register bank and configuration when handling their streams.
> 
> This patch adds a new char *sec_sid field to PCIDevice, together with
> a "sec-sid" QOM property. The property is intended to carry the
> platform-defined SEC_SID for the device; for now only Non-secure and
> Secure security states are supported.
> 
> Use a string property and validate it in pci_qdev_realize() before
> registering the device. Accept only the case-sensitive strings
> "non-secure" and "secure" when the property is set.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> ---
>  include/hw/pci/pci_device.h |  3 +++
>  hw/pci/pci.c                | 14 ++++++++++++++
>  2 files changed, 17 insertions(+)
> 
> diff --git a/include/hw/pci/pci_device.h b/include/hw/pci/pci_device.h
> index 5cac6e16886..6e6c49fdd19 100644
> --- a/include/hw/pci/pci_device.h
> +++ b/include/hw/pci/pci_device.h
> @@ -187,6 +187,9 @@ struct PCIDevice {
>      uint32_t max_bounce_buffer_size;
>  
>      char *sriov_pf;
> +
> +    /* Arm SMMU SEC_SID */
> +    char *sec_sid;
>  };
>  
>  static inline int pci_intx(PCIDevice *pci_dev)
> diff --git a/hw/pci/pci.c b/hw/pci/pci.c
> index 57072590b11..7b6b4509e5f 100644
> --- a/hw/pci/pci.c
> +++ b/hw/pci/pci.c
> @@ -107,6 +107,13 @@ static const Property pci_props[] = {
>      DEFINE_PROP_STRING("sriov-pf", PCIDevice, sriov_pf),
>      DEFINE_PROP_BIT("x-pcie-ext-tag", PCIDevice, cap_present,
>                      QEMU_PCIE_EXT_TAG_BITNR, true),
> +
> +    /*
> +     * System-defined, statically configured SEC_SID for this PCI device, used
> +     * by Arm SMMU. Only support "non-secure" and "secure" security states.
> +     */
> +    DEFINE_PROP_STRING("sec-sid", PCIDevice, sec_sid),
> +
>      { .name = "busnr", .info = &prop_pci_busnr },
>  };
>  
> @@ -2287,6 +2294,13 @@ static void pci_qdev_realize(DeviceState *qdev, Error **errp)
>      bool is_default_rom;
>      uint16_t class_id;
>  
> +    if (pci_dev->sec_sid && strcmp(pci_dev->sec_sid, "non-secure") &&
> +        strcmp(pci_dev->sec_sid, "secure")) {
> +        error_setg(errp, "Invalid sec-sid value '%s'; "
> +                   "expected 'non-secure' or 'secure'", pci_dev->sec_sid);
> +        return;
> +    }
> +
>      /*
>       * capped by systemd (see: udev-builtin-net_id.c)
>       * as it's the only known user honor it to avoid users


