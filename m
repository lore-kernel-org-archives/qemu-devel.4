Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE4D606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DdfVrqPG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rrfr9BbV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIFs-0003vx-05; Wed, 23 Dec 2026 04:03:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgIFe-0003t8-VI
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:03:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgIFc-0001jM-Jc
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:03:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798016591;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hlaFCJWZx+sde1g5e/MwdM0oU31Mh1BdrG0W0DDBwY0=;
 b=DdfVrqPGXe5PGCmNzVLm5hUbelxFhF3R0/t8ScLNY61pUvdRpZku+kLIfiQqXq4/oRSI6+
 lp9q4y+BuRiCDHu3w6FOmiNCYn7of3gKqWUdhDtOQD5FebYD6lMNTYREeeLkGsnWTxomyj
 z3xbCC9lisP/SN7PilXexPG1pu2rFdg=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-665-28LA3QwBM4m-px5uWT49oQ-1; Wed, 23 Dec 2026 09:03:09 +0000
X-MC-Unique: 28LA3QwBM4m-px5uWT49oQ-1
X-Mimecast-MFC-AGG-ID: 28LA3QwBM4m-px5uWT49oQ_1798016588
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-c5991f6bd78so141959766b.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798016588; x=1798621388; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hlaFCJWZx+sde1g5e/MwdM0oU31Mh1BdrG0W0DDBwY0=;
 b=Rrfr9BbVaZqvqo+7NxNRmRmng4JvFhRxvA4VlN3YhIVOEK3jaOdK3VP/vERlNOi+9O
 KGTVaXcJ7+z4AaTH5g61FpLm0Ts+m6zGoHX/Jdb/PhgRJ/cQVHNMG3UWYxkWCljUBBm2
 6UBoJrhzjbax5pnzdfiO8F+jGMJ/F5s+HagN6tEp+XpVcVoyfrjwSpqsipZt7YjXA39M
 PC6woUHkixfnHJNVw0x4shJQIkfTfRBKH63bej3Dpk3Smmws8lDXzLSQgvvqTxjB1EeG
 JlS8l8X9+Fuq4m2FRSF7uxZbvJ5RSN0Ypvep5lo4xU7BGmjkJ2pxvmcKpMcMEpB2yICA
 u0pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798016588; x=1798621388;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hlaFCJWZx+sde1g5e/MwdM0oU31Mh1BdrG0W0DDBwY0=;
 b=mc2CubPTB8VzKj8sJC9BCOEJd9FV43BPNYD1TIZFUZdECw0pZV0rdy5BNTH2joAupe
 A72BjO+h3AZxERJdEVr6qBnTXCzP+BXU702IwXFbWRj7hhKRbx/67CEpwENTPPCN5cJS
 MBump99av6c2IUS8ixAKEh876LG+5MfOGCnMkfSHFPF5PGO1Dvk6eqZXjyzTJohYFMy8
 470HIpV2+5d8LZwGlhuKOxWTIP3KC3KmRl1QVqMl0Md17ZjynLZKXE7b55fht+7R9YMe
 ZF4V1lBhurvg4KDtCZF5KkBUPDlyxxDpGAhvNURAr7QRqoFFWNItZipcQwGzx0+a8HZt
 yh8w==
X-Forwarded-Encrypted: i=1;
 AL+hErEdWpPDSXBHkYrHDanv14wWpcagKauZjPmsmZlARpAXEfJsApugy7lSVqiwtNxx/R1ObD7CDYTuSAD/@nongnu.org
X-Gm-Message-State: AB4q+uGS1S7TT8ZZK1pLnlF+pZuxRdrMTUI2c6tmM7KPjH0yp8FUlM4O
 u77yN6oqmcAClSkLy98AfLzuOuoetymeVb6Azal2J0d0V567+rLRvwEBZR8zMwaKL/yCrT6T2R5
 H2nZw4f8MHWTJABw+ObGtc2HfIWKB7ywC+7HUOlvY23siK0y+SsPzrv3u
X-Gm-Gg: AZFdTZcql0TmaUWhJa9OBNRwEb4ezXnqPKF95O0F+OoYEexMYGkOJWS0o/CANPvzkNN
 aJOSQDx8Q+DGFBI4xgr2KP0m3QDFJtHW4YiUKlb6EO+qTD8cc13VWhy2Da4OQfelptPFJVa3ZeW
 6plA0G34YzVxQMsF66KpSaPtOmIkId4U+hmqcl4gUgCmTz227mMs4EyzkWoR+V/4ms6T1IXZUc3
 FVIT6ZYe18dsWzSMLu3iL8i05ihumDP7qhD5j0BwdcEMOSoKAJKuT9WXMHIea8a2HuuLSqtPu+6
 gDPGtMXWRtsCWefthJSY0FcjDxvWZwmGVfRadwDVs8i1no82GmrMvjUdhJtefgFYDBt1tF2MVe9
 VY3IRX8QX2Jz56+YevVZlJigqXrOlZDkypK4X/0BBa8LmU+b11sLEPe6xMori3RivdT1/0huv87
 r0crcKce8MPpu8yfD1NAY9ZWdpnw==
X-Received: by 2002:a17:907:86a5:b0:c59:a211:73 with SMTP id
 a640c23a62f3a-c59ea811aa7mr304962166b.20.1798016587726; 
 Wed, 23 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:a17:907:86a5:b0:c59:a211:73 with SMTP id
 a640c23a62f3a-c59ea811aa7mr304943066b.20.1798016585832; 
 Wed, 23 Dec 2026 01:03:05 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm8007776f8f.55.2026.12.23.01.03.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 01:03:05 -0800 (PST)
Message-ID: <2c350043-7418-480b-9efc-81ee1fecb3fd@redhat.com>
Date: Wed, 23 Dec 2026 10:03:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 14/21] target/arm: add grace-v1 named CPU model
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-15-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-15-khushit.shah@nutanix.com>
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



On 12/8/26 4:39 PM, Khushit Shah wrote:
> Add a KVM-only named CPU model for NVIDIA Grace, inheriting from
> neoverse-v2-v1. Because there is no public Grace TRM, this model is
> based on ID register dumps from actual Grace systems, which appear to
> implement Neoverse V2 r0p0 with the SoC crypto opt-ins enabled.
> 
> The extra properties are SM3/SM4, SHA1/SHA2/SHA3/PMULL, the matching
> SVE AES/SHA3/SM4 bits, and CTR_EL0.DIC.
> 
> Final ID register state requested from KVM for "grace-v1":
> [  0] AIDR_EL1                 = 0x0000000000000000
> [  1] CLIDR_EL1                = 0x0000000000000000
> [  2] CTR_EL0                  = 0x00000000b444c004
> [  3] DCZID_EL0                = 0x0000000000000004
> [  4] GMID_EL1                 = 0x0000000000000000
> [  5] ID_AA64AFR0_EL1          = 0x0000000000000000
> [  6] ID_AA64AFR1_EL1          = 0x0000000000000000
> [  7] ID_AA64DFR0_EL1          = 0x000000f010305009
> [  8] ID_AA64DFR1_EL1          = 0x0000000000000000
> [  9] ID_AA64DFR2_EL1          = 0x0000000000000000
> [ 10] ID_AA64FPFR0_EL1         = 0x0000000000000000
> [ 11] ID_AA64ISAR0_EL1         = 0x0221111110212120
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
> [ 24] ID_AA64ZFR0_EL1          = 0x0000110100110021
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

Both Graviton and Grace overrides look good to me. Just had this comment related to the usage of r0p0 as a parent.

Maybe if some crypto features are usually grouped together, you may add an helper to factorize the code.

Thanks

Eric

> ---
>  hw/arm/virt.c           |  1 +
>  target/arm/cpu-models.c | 23 +++++++++++++++++++++++
>  2 files changed, 24 insertions(+)
> 
> diff --git a/hw/arm/virt.c b/hw/arm/virt.c
> index 426c9c1514..0fa58ac8d3 100644
> --- a/hw/arm/virt.c
> +++ b/hw/arm/virt.c
> @@ -4157,6 +4157,7 @@ static GPtrArray *virt_get_valid_cpu_types(const MachineState *ms)
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("arm-v9.0-a-v1")));
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-v2-v1")));
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("graviton4-v1")));
> +        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("grace-v1")));
>      }
>      if (target_aarch64()) {
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53")));
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> index 6fb3fc63a6..7657d3b2c6 100644
> --- a/target/arm/cpu-models.c
> +++ b/target/arm/cpu-models.c
> @@ -17,6 +17,7 @@
>   * arm-v9.0-a-v1
>   *   neoverse-v2-v1 (r0p0)
>   *     graviton4-v1
> + *     grace-v1
>   * SPDX-License-Identifier: GPL-2.0-or-later
>   */
>  
> @@ -252,10 +253,32 @@ static const ArmModelPropValue graviton4_v1_props[] = {
>      MODEL_PROP_END,
>  };
>  
> +/* Based on neoverse-v2-v1, with opt-in cryptographic features. */
> +static const ArmModelPropValue grace_v1_props[] = {
> +    /* ID_AA64ISAR0_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SM4", NUM, 1), /* FEAT_SM4 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SM3", NUM, 1), /* FEAT_SM3 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA3", NUM, 1), /* FEAT_SHA3 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA2", NUM, 2), /* FEAT_SHA256 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA1", NUM, 1), /* FEAT_SHA1 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_AES", NUM, 2), /* FEAT_PMULL */
> +
> +    /* ID_AA64ZFR0_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_AES", NUM, 2), /* FEAT_SVE_PMULL128 */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_SHA3", NUM, 1), /* FEAT_SVE_SHA3 */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_SM4", NUM, 1), /* FEAT_SVE_SM4 */
> +
> +    /* CTR_EL0 */
> +    MODEL_PROP("SYSREG_CTR_EL0_DIC", NUM, 1),
> +
> +    MODEL_PROP_END,
> +};
> +
>  static const ArmNamedCpuModel arm_cpu_models[] = {
>      {"arm-v9.0-a-v1", NULL, arm_v9_0_a_v1_props},
>      {"neoverse-v2-v1", "arm-v9.0-a-v1", neoverse_v2_v1_props},
>      {"graviton4-v1", "neoverse-v2-v1", graviton4_v1_props},
> +    {"grace-v1", "neoverse-v2-v1", grace_v1_props},
>      {NULL, NULL, NULL}
>  };
>  


