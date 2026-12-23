Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F204A606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IenOAqMh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=h9fdKMKi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgI3p-0001Nc-Nn; Wed, 23 Dec 2026 03:51:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgI3p-0001NP-39
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 03:51:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgI3l-0005yL-HC
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 03:51:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798015855;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=wFQvLbrFzfaPazNBJ0fbnzUJBrsJVmSRnwC3oFJuFMw=;
 b=IenOAqMhni2T/eheYDEmUXDyayBs3KHzxndu9XL2s4auclpCrq1qnxAUPTpTt8HE+WJxCR
 XVDfVz24LmWDboGXsM+5a4t1brs5fn6Hw3bhRF99okLGrqFxwnXzAvI1bPqVIbbT4SqgwJ
 IjlLJkm6d2DpPDiqLAF6+YYW3wcZZlo=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-269-Z7yuKeazO82Sn7hQQoPQjA-1; Wed, 23 Dec 2026 08:50:53 +0000
X-MC-Unique: Z7yuKeazO82Sn7hQQoPQjA-1
X-Mimecast-MFC-AGG-ID: Z7yuKeazO82Sn7hQQoPQjA_1798015852
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4eb608d72e0so988331f8f.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 00:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798015852; x=1798620652; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wFQvLbrFzfaPazNBJ0fbnzUJBrsJVmSRnwC3oFJuFMw=;
 b=h9fdKMKisW+pBit6Bq8XdEwyA3LjcjaBJfZh5Z3u/w8d831uwZBOlJpeE6M8tdVdeo
 zyli2IM72uAB53tqak+BbepOjVbqGfdr5r5+6WTU1jvDZrwhSm0mtd2RE84/0yKLKcYn
 FTKNn+c6MX9b6OLZpdm8kdCtr6ldLmqKkABoszbYp0+7ydpxggeJ/gxWzuxPjRdS0eY7
 MehtbtBH8pmMqPE9DchD5IUFzpvfPdL/yKXDndVi96fhy/QxukmOGZKJfJntouizQ6Gg
 F/6aICuAeio1eDYrvMHshgrhEP0g5o+RagF7gwwzEHxYIjPDPJTCvcj80j8WkYDJkb1d
 meJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798015852; x=1798620652;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wFQvLbrFzfaPazNBJ0fbnzUJBrsJVmSRnwC3oFJuFMw=;
 b=S7UsRwS75cQnNiRJlsC0QmQ3vcvw8rCqk3FcT/8XaFQ9HCR/NdAoKCpARsz7fgO85S
 9Ly1RdVVC1Au/4bEPpIIhcBEHxPPMGvDnTWQB9Cq5nnJVZuZDANZRPfn03nBh41mo0f4
 ZBN3+Pba05Zu5KUDpttPCYtdtog2lIGzJGMWTp8xguGMxqVqOcmiA65J5/dnA3e9bYbW
 M9Qyar1jrzzovuGFoOR/nElNuKK+YTDY8al2kCS4R5O+pv4kAWIFxDFNtaeP0UHzSYLX
 C/VjNcRHPAfNJbNCaZckwWsgtYZs9VBmuBkwev0CLS6sk772E/WWfurDfJhTLHwfn7Fq
 t2EA==
X-Forwarded-Encrypted: i=1;
 AL+hErEuVrlZsOTEHbDdZqjrBIFbaQxXhxQS5QKMciRPpZ8+9i3JuzwEA9U5Y1Qq6+G8yvfArFBFYxLhGCNm@nongnu.org
X-Gm-Message-State: AB4q+uH3Bz5qnByjsyOqKynHThwLW+P5fWPkN9LCuCnW+9Pw6UBvDXGO
 ap6OnjHfgmzuWX+YVknXhl8uePAoZ/CW10IOspvKlQCBoWP7YngmDRTyzvK5mMRl3oMYHNLL6xd
 36CfSGgpG1uDqhdqqeRRb8qwAX/CRpbt4gHPIIaKX5SYWSoXhDA7alBx4
X-Gm-Gg: AZFdTZemyxb9IItalysE0V0ctBWG0h8Zy/7ssEBppNq8C2azhdDDGWyIoWoehc/HlwX
 J7yzxRqbGyjac+Kjqps2DvHozjfuwLwqWwOtQYuT11k01P4PfnGZkWGuFo0u7m25CF08/ZoZBHY
 QSM9XHsCNwZtgO66bPYdjRjjdpWsW24MiEAEbqjxlXSP25tsOQzamkS7og/xseWcqtqywy5sS0R
 M+859zbkS0hGhs53AilbAkIjgM7ZrUhM5nXO175+fXo3RzdH1QJD6WyjVLXlgK3AZApXX1tDS+T
 +6fkKKRXR0nAPWzpQCtiK752vEtNAzz35llF2OsRTX0zsH/PCOLms0tTvVF2XqwWjJ5O4ncUFyp
 WbQcTe/U9C88eVzJ2gYiI9RVhOOUyFKs7p2Ocbzgx4iICUgLs3K9v7MVWdxBxSo8Rxw/ItzCZwz
 FnbxzP52KD7Dgdqnq3NhLKyC4MEA==
X-Received: by 2002:a05:6000:2c05:b0:4ec:f2d8:3bf2 with SMTP id
 ffacd0b85a97d-4f00dbfa44dmr9084399f8f.55.1798015852304; 
 Wed, 23 Dec 2026 00:50:52 -0800 (PST)
X-Received: by 2002:a05:6000:2c05:b0:4ec:f2d8:3bf2 with SMTP id
 ffacd0b85a97d-4f00dbfa44dmr9084359f8f.55.1798015851908; 
 Wed, 23 Dec 2026 00:50:51 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm2904842f8f.11.2026.12.23.00.50.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 00:50:51 -0800 (PST)
Message-ID: <2d71ee46-9853-4904-8173-acdca172ab96@redhat.com>
Date: Wed, 23 Dec 2026 09:50:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 12/21] target/arm: add neoverse-v2-v1 named CPU
 model
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-13-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-13-khushit.shah@nutanix.com>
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Add a KVM-only named CPU model for Neoverse V2 (TRM 102375, r0p0),
I would really prefer we name it -r0p0 instead of -v1
x86 named models also have heterogeneous naming conventions 

Also you need to document somewhere how we are supposed to handle defintion errors in a model (version increment?)

By the way I have the impression the TRM for r0p0 cannot be downloaded anymore from 
https://support.arm.com/documentation/102375/0002
r0p1 (superseded) and r0p2 can but I don't find r0p0


Should we start with r0p1 instead which seems to be the 1st public release?
> inheriting from arm-v9.0-a-v1. The property list is the subset of the
> TRM that KVM can virtualize for a non-nested guest.
> 
> EL2, EL3, and SEL2 are left unimplemented. AMU, MPAM, SPE, TRF, and	
> similar features are omitted because KVM does not virtualize them. SoC
> crypto opt-ins
weird nl

What is the situation with EL2. How do you enable EL2 support (through legacy composite option?). EL2 is supported by KVM.

Some deviations between TRM and the model are not documented I think
Field				TRM		Model
ID_AA64PFR0_EL1.CSV2		2		1
MMFR0.TGran4_2			2		1
MMFR0.TGran64_2			2		1
MMFR0.TGran16_2			2		1
PFR1.MTE			1		0
MFR2.{NV,CCIDX} 		2		0

Thanks

Eric


> are left unimplemented. PMU stays disabled for named models.
> 
> Some fields that a non-EL2 guest does not use (VH, EVT, S2FWB, E2H0) are
> still pinned to the TRM value because KVM does not allow userspace to
> lower them.
> 
> Final ID register state requested from KVM for "neoverse-v2-v1":
> [  0] AIDR_EL1                 = 0x0000000000000000
> [  1] CLIDR_EL1                = 0x0000000000000000
> [  2] CTR_EL0                  = 0x000000009444c004
> [  3] DCZID_EL0                = 0x0000000000000004
> [  4] GMID_EL1                 = 0x0000000000000000
> [  5] ID_AA64AFR0_EL1          = 0x0000000000000000
> [  6] ID_AA64AFR1_EL1          = 0x0000000000000000
> [  7] ID_AA64DFR0_EL1          = 0x000000f010305009
> [  8] ID_AA64DFR1_EL1          = 0x0000000000000000
> [  9] ID_AA64DFR2_EL1          = 0x0000000000000000
> [ 10] ID_AA64FPFR0_EL1         = 0x0000000000000000
> [ 11] ID_AA64ISAR0_EL1         = 0x0221100010210000
> [ 12] ID_AA64ISAR1_EL1         = 0x0011111101211052
> [ 13] ID_AA64ISAR2_EL1         = 0x0000000000000000
> [ 14] ID_AA64ISAR3_EL1         = 0x0000000000000000
> [ 15] ID_AA64MMFR0_EL1         = 0x0000011100101125
> [ 16] ID_AA64MMFR1_EL1         = 0x0000000010312122
> [ 17] ID_AA64MMFR2_EL1         = 0x1221011110001011
> [ 18] ID_AA64MMFR3_EL1         = 0x0000000000000000
> [ 19] ID_AA64MMFR4_EL1         = 0x0000000000000000
> [ 20] ID_AA64PFR0_EL1          = 0x1101000120110011
> [ 21] ID_AA64PFR1_EL1          = 0x0000000000000021
> [ 22] ID_AA64PFR2_EL1          = 0x0000000000000000
> [ 23] ID_AA64SMFR0_EL1         = 0x0000000000000000
> [ 24] ID_AA64ZFR0_EL1          = 0x0000100000110001
> [ 25] ID_AFR0_EL1              = 0x0000000000000000
> [ 26] ID_DFR0_EL1              = 0x0000000000000000
> [ 27] ID_DFR1_EL1              = 0x0000000000000000
> [ 28] ID_ISAR0_EL1             = 0x0000000000000000
> [ 29] ID_ISAR1_EL1             = 0x0000000000000000
> [ 30] ID_ISAR2_EL1             = 0x0000000000000000
> [ 31] ID_ISAR3_EL1             = 0x0000000000000000
> [ 32] ID_ISAR4_EL1             = 0x0000000000000000
> [ 33] ID_ISAR5_EL1             = 0x0000000000000000
> [ 34] ID_ISAR6_EL1             = 0x0000000000000000
> [ 35] ID_MMFR0_EL1             = 0x0000000000000000
> [ 36] ID_MMFR1_EL1             = 0x0000000000000000
> [ 37] ID_MMFR2_EL1             = 0x0000000000000000
> [ 38] ID_MMFR3_EL1             = 0x0000000000000000
> [ 39] ID_MMFR4_EL1             = 0x0000000000000000
> [ 40] ID_MMFR5_EL1             = 0x0000000000000000
> [ 41] ID_PFR0_EL1              = 0x0000000000000000
> [ 42] ID_PFR1_EL1              = 0x0000000000000000
> [ 43] ID_PFR2_EL1              = 0x0000000000000000
> [ 44] MIDR_EL1                 = 0x00000000410fd4f0
> [ 45] MPIDR_EL1                = 0x0000000080000000
> [ 46] MVFR0_EL1                = 0x0000000000000000
> [ 47] MVFR1_EL1                = 0x0000000000000000
> [ 48] MVFR2_EL1                = 0x0000000000000000
> [ 49] REVIDR_EL1               = 0x0000000000000000
> [ 50] SMIDR_EL1                = 0x0000000000000000
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ------------
> Changes from v4 -> v5:
> - Moved MIDR_EL1.Architecture to arm-v9.0-a-v1
> - add SYSREG_ID_AA64MMFR0_EL1_TGran4 to neoverse-v2-v1
> ---
>  hw/arm/virt.c           |  1 +
>  target/arm/cpu-models.c | 97 +++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 98 insertions(+)
> 
> diff --git a/hw/arm/virt.c b/hw/arm/virt.c
> index a36c1561c9..05b6d49543 100644
> --- a/hw/arm/virt.c
> +++ b/hw/arm/virt.c
> @@ -4155,6 +4155,7 @@ static GPtrArray *virt_get_valid_cpu_types(const MachineState *ms)
>      }
>      if (kvm_enabled() && target_aarch64()) {
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("arm-v9.0-a-v1")));
> +        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-v2-v1")));
>      }
>      if (target_aarch64()) {
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53")));
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> index 7095913534..13c973eef3 100644
> --- a/target/arm/cpu-models.c
> +++ b/target/arm/cpu-models.c
> @@ -13,6 +13,9 @@
>   * Assumptions:
>   *     - All named CPU model properties are idempotent.
>   *
> + * Current Hierarchy:
> + * arm-v9.0-a-v1
> + *   neoverse-v2-v1 (r0p0)
>   * SPDX-License-Identifier: GPL-2.0-or-later
>   */
>  
> @@ -129,8 +132,102 @@ static const ArmModelPropValue arm_v9_0_a_v1_props[] = {
>      MODEL_PROP_END,
>  };
>  
> +/* Neoverse V2 CPU model (TRM 102375, r0p0), inherits from arm-v9.0-a-v1. */
> +static const ArmModelPropValue neoverse_v2_v1_props[] = {
> +    /* MIDR_EL1 */
> +    MODEL_PROP("SYSREG_MIDR_EL1_Implementer", NUM, 0x41), /* ARM */
> +    MODEL_PROP("SYSREG_MIDR_EL1_Variant", NUM, 0x0), /* r0p0*/
> +    MODEL_PROP("SYSREG_MIDR_EL1_Revision", NUM, 0x0), /* r0p0 */
> +    MODEL_PROP("SYSREG_MIDR_EL1_PartNum", NUM, 0xD4F), /* Neoverse V2 */
> +
> +    /* ID_AA64PFR0_EL1 */
> +    /* Neoverse V2 implements CSV2.2 but CSV2 is capped to 1.0 by KVM */
> +    /* AMU and MPAM are not supported by KVM */
> +    /* SEL2 is left not implemented for non-virtualized VM */
> +    /* EL2 and EL3 are not implemented for non-virtualized VM */
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_SVE", NUM, 1), /* FEAT_SVE */
> +    MODEL_PROP("sve128", BOOL, true),
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_RAS", NUM, 2), /* override; FEAT_RASv1p1 */
> +
> +    /* ID_AA64PFR1_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64PFR1_EL1_SSBS", NUM, 2), /* FEAT_SSBS2 */
> +
> +    /* ID_AA64ZFR0_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_I8MM", NUM, 1), /* FEAT_I8MM */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_BF16", NUM, 1), /* FEAT_BF16 */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_BitPerm", NUM, 1), /* FEAT_SVE_BitPerm */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_SVEver", NUM, 1), /* FEAT_SVE2 */
> +    /* Other ID_AA64ZFR0_EL1 fields are SoC opt-ins */
> +
> +    /* ID_AA64DFR0_EL1 */
> +    /* KVM does not virtualize FEAT_TRBE, FEAT_TRF, or FEAT_SPE. */
> +    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_CTX_CMPs", NUM, 1), /* 2 context-aware BPs */
> +    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_WRPs", NUM, 3), /* 4 watchpoints */
> +    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_BRPs", NUM, 5), /* 6 breakpoints */
> +
> +    /* ID_AA64ISAR0_EL1 */
> +    /* Many fields are SoC opt-ins; no mandatory overrides from Armv9.0-a-v1 */
> +
> +    /* ID_AA64ISAR1_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_I8MM", NUM, 1), /* FEAT_I8MM */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_DGH", NUM, 1), /* FEAT_DGH */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_BF16", NUM, 1), /* FEAT_BF16 */
> +    /* FEAT_PAuth2, QARMA5 is implemented */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_GPA", NUM, 1),
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_APA", NUM, 5),
> +
> +    /* ID_AA64MMFR0_EL1 */
> +    /* Keep stage-2 translations unimplemented for non-virtualized guests */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran4", NUM, 0), /* supported */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran64", NUM, 0), /* supported */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran16", NUM, 1), /* supported */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_SNSMem", NUM, 1), /* supported */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_BigEnd", NUM, 1), /* supported */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_ASIDBits", NUM, 2), /* 16 bits ASID */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_PARange", NUM, 5), /* 48 bits PA Range */
> +
> +    /* ID_AA64MMFR1_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_XNX", NUM, 1), /* FEAT_XNX */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_PAN", NUM, 3), /* override; FEAT_PAN3 */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_VMIDBits", NUM, 2), /* 16 bits */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_HAFDBS", NUM, 2), /* FEAT_HAFDBS */
> +    /*
> +     * VHE is not needed for non-virtualized guests, but KVM does not
> +     * support writing to it.
> +     */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_VH", NUM, 1),
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_HPDS", NUM, 2), /* override; FEAT_HPDS */
> +
> +    /* ID_AA64MMFR2_EL1 */
> +    /*
> +     * FEAT_EVT, FEAT_S2FWB not needed for non-virtualized guests, but KVM
> +     * does not support writing to them.
> +     */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_EVT", NUM, 2),
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_BBM", NUM, 2), /* FEAT_BBM2 */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_FWB", NUM, 1), /* FEAT_S2FWB */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_ST", NUM, 1), /* FEAT_TTST */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_IESB", NUM, 1), /* FEAT_IESB */
> +    /* FEAT_CCIDX not virtualized by KVM */
> +    /* FEAT_NV not presented for non-virtualized guests */
> +
> +    /* CTR_EL0 */
> +    MODEL_PROP("SYSREG_CTR_EL0_IDC", NUM, 1),
> +    MODEL_PROP("SYSREG_CTR_EL0_CWG", NUM, 4), /* Cache-writeback granule */
> +    MODEL_PROP("SYSREG_CTR_EL0_ERG", NUM, 4),
> +    MODEL_PROP("SYSREG_CTR_EL0_DminLine", NUM, 4), /* 64 bytes */
> +    MODEL_PROP("SYSREG_CTR_EL0_IminLine", NUM, 4), /* 64 bytes */
> +    MODEL_PROP("SYSREG_CTR_EL0_L1Ip", NUM, 3), /* PIPT */
> +
> +    /* DCZID_EL0 */
> +    MODEL_PROP("SYSREG_DCZID_EL0_BS", NUM, 4), /* 64 bytes */
> +
> +    MODEL_PROP_END
> +};
> +
>  static const ArmNamedCpuModel arm_cpu_models[] = {
>      {"arm-v9.0-a-v1", NULL, arm_v9_0_a_v1_props},
> +    {"neoverse-v2-v1", "arm-v9.0-a-v1", neoverse_v2_v1_props},
>      {NULL, NULL, NULL}
>  };
>  


