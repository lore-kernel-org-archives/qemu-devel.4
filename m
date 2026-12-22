Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D86606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SyYuay0B;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=V3V7AArP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg37G-0006ap-Ca; Tue, 22 Dec 2026 11:53:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg36p-0006XT-4g
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:53:07 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg36l-0008Au-Ph
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:53:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797958382;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=0phGROefV6LEyNMVyWvSItiuLfUYJQeWdsd8hfnzgUY=;
 b=SyYuay0B6jn/2n7g1nZy44Iwk7jsSoUocUx9aR8fZvZjJiSiZy5a9UHUoCN5z2ga77XuZs
 9sBTuWHk4GaFZQlUW+fbCT6q707zMNRO0GkozGn/tQlPyJhJkpNhhSbP5NBywLBYQhr3ht
 jmXIIvIPjpf9KGN69agIWZy/n5XsgbM=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-673-L2s2gVB9O9KiyavC9UBbWQ-1; Tue, 22 Dec 2026 16:53:00 +0000
X-MC-Unique: L2s2gVB9O9KiyavC9UBbWQ-1
X-Mimecast-MFC-AGG-ID: L2s2gVB9O9KiyavC9UBbWQ_1797958380
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4eff9cc69d2so689929f8f.3
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 08:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797958379; x=1798563179; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0phGROefV6LEyNMVyWvSItiuLfUYJQeWdsd8hfnzgUY=;
 b=V3V7AArPgJXEWaWze7vx9LCj/cQdeW9el4bzz8NzP9PBTlAX5iVGlaJEqY+b/4xPh0
 adhK3LKUbjLIh3aXNymiuXXBVw8eIy0q+0V/V/nW1oZBerEh0M72TMdDefQXzC7C4Xa8
 Kh7l20teBxDvcjvS0TDJ63CksBg2s3XHLbEXSn0UTLUVNJzwHWWKpLd61OYXPVvF7TTh
 Nk3HQpr82JRwV7/e586iZVh4F0id0zkMDdO0GYhBKX30DpLAjaA5DkwGFck6jr6TIKAC
 c88o66Ex4vxiqSN1Fq7NJShmWfvp0JuWCNELwA96kf3iuQVC84/DFFKmfKB/gv2CUKIo
 hddA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797958379; x=1798563179;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0phGROefV6LEyNMVyWvSItiuLfUYJQeWdsd8hfnzgUY=;
 b=VdlXmjSvLA7o0fJAXFqSbTRWsPOClFxqzkcxZwkn8eq83R4QViQ2cnWdH5slwyk1bJ
 ed60ocvkdjA4nR5wePtio0VKnD/5LADLBOIJQbY7UHPULifQwDpaMavAWmjyBQU2+XKp
 Il6BEy3YoLSeJoLjsNvlGOxFPiC/s74i5xWV24wQDKc0RWMIpCqi9Gv6BthEVlAUacsN
 rbTbGWUunwggjWXXB4vpWyd/GYLBTwnNPI60frKg0Ie7VZ2WT4FWHFOKZhPpi/Msl4kK
 8/kb3mUMbnYQ3EMe/tjKHvmpvTeYThiQRtHfqj0WsZ14kTaEh1Ia0dOXQIZdOhe0m/F8
 R5jQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEQCAvfHixtalMthUoPDsiIS582Vx6D5dQX5ioi6tS4FCBavN2/J6hL/m7CVQyUWTZ+jseiE4oNVcUF@nongnu.org
X-Gm-Message-State: AB4q+uEFvJ9jXHEjDNM5h/5WQ2h6HNMqdrNlxWyWWZGgvEz7ouwoaN+u
 S2EZs/mFbPC1+xVPtS6iaJ9G2x2+x/JanKP2moW9dshK2hGHg6K84vJw6TMcdNE73ap/lv/T0J6
 f4RdyQU1fMftQsFg0sGs2tSw51itVNq0Dej4HFuxHvOXTgbiLDGhrRhlt
X-Gm-Gg: AZFdTZcbAWQF+r2rFU/cmIdFRxfRhVkoY5CdyseTWU8ELedTfW3TLDy2k2D1vZZgKqC
 uJSioiDnkiVyycBelgfPXq5lWIVT7W1uZMcVwx8AMSKDJngO67PEVslk0o/NJqslAlXdCq8S0g8
 rH+HhINwamUh+vJ3dyrtuvipoy8HjP+5ANikLLwcHQ3niFsN3LbEyEHxuQrRdk3FAVHoCq7/olG
 A7+KZWxpE9ExS7BS0qotW2ynweRVy1JpY2y+tWiDaJmSYx5oMu50QvUsm2sNgE5hW8pRghqE/Px
 3D9LNgFeIwETlbCowPINmkw74xcqgrc+/tJ1CETA0tHJMJrO3Nk84L1dGvO3nxVr+76kdlg2jfJ
 WYhX73wTzumiqdS4bzijn5yinbrAK7jHnB91eGoigwrEXUfsOUw/ALk131oLQjh8TNmh303V2x6
 TT06mNircjigNBtj3bmLqiFMb+OQ==
X-Received: by 2002:a05:6000:18a7:b0:4ef:1733:990 with SMTP id
 ffacd0b85a97d-4f00dc01f9bmr5799359f8f.33.1797958379419; 
 Tue, 22 Dec 2026 08:52:59 -0800 (PST)
X-Received: by 2002:a05:6000:18a7:b0:4ef:1733:990 with SMTP id
 ffacd0b85a97d-4f00dc01f9bmr5799297f8f.33.1797958378862; 
 Tue, 22 Dec 2026 08:52:58 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm25841533f8f.40.2026.12.22.08.52.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 08:52:58 -0800 (PST)
Message-ID: <3b303f8b-3dec-43de-a733-19890b9ae99e@redhat.com>
Date: Tue, 22 Dec 2026 17:52:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 09/21] target/arm: fix SVE finalize for named CPU
 models
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-10-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-10-khushit.shah@nutanix.com>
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit, 

On 12/8/26 4:39 PM, Khushit Shah wrote:
> As named CPU models define their feature set explicitly, their SVE
> vector lengths must not be derived from the host.
> 
> When SVE is enabled without an sve<N> setting, require the named model
> to specify its supported vector lengths rather than inheriting them from
> the host.
> 
> Also, when SVE is disabled, sync any ZFR0 SYSREG_ props to the cpu->isar
s/sync/make sure ID_AA64ZFR0_EL1 is RAZ

> stats, for better user experience.
for correctness> 
> In hindsight, if user provides -cpu SYSREG_SVE=0,SYSREG_..ZFRO..=x then
SYSREG_SVE? don't you use the legacy composite option?

if user/named model provides ?

> we ignore the ZFR0 overrides as that is not a valid configuration.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> -----------
> Note: TODO: document the behavior
> ---
>  target/arm/cpu-models-stubs.c | 13 ++++++++++
>  target/arm/cpu.c              |  8 ++++++
>  target/arm/cpu32-stubs.c      |  5 ++++
>  target/arm/cpu64.c            | 47 +++++++++++++++++++++++++++++++++++
>  target/arm/internals.h        |  1 +
>  target/arm/meson.build        |  1 +
>  6 files changed, 75 insertions(+)
>  create mode 100644 target/arm/cpu-models-stubs.c
> 
> diff --git a/target/arm/cpu-models-stubs.c b/target/arm/cpu-models-stubs.c
> new file mode 100644
> index 0000000000..72425fcc15
> --- /dev/null
> +++ b/target/arm/cpu-models-stubs.c
> @@ -0,0 +1,13 @@
> +/*
> + * ARM named CPU models stubs.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "cpu-models.h"
> +#include "kvm_arm.h"
> +
> +const ArmNamedCpuModel *arm_find_model(const char *name)
> +{
> +    return NULL;
> +}
> diff --git a/target/arm/cpu.c b/target/arm/cpu.c
> index c5bb8cdb4f..b136ecf9d7 100644
> --- a/target/arm/cpu.c
> +++ b/target/arm/cpu.c
> @@ -1818,6 +1818,14 @@ void arm_cpu_finalize_features(ARMCPU *cpu, Error **errp)
>              error_propagate(errp, local_err);
>              return;
>          }
> +
> +        if (kvm_enabled()) {
> +            aarch64_sync_sve_sysregs(cpu, &local_err);
> +            if (local_err != NULL) {
> +                error_propagate(errp, local_err);
> +                return;
> +            }
> +        }
>      }
>  
>      if (kvm_enabled()) {
> diff --git a/target/arm/cpu32-stubs.c b/target/arm/cpu32-stubs.c
> index ee5abd34f9..97abe1eb60 100644
> --- a/target/arm/cpu32-stubs.c
> +++ b/target/arm/cpu32-stubs.c
> @@ -49,3 +49,8 @@ void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp)
>  {
>      g_assert_not_reached();
>  }
> +
> +void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp)
> +{
> +    g_assert_not_reached();
> +}
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index ee29d94dba..56f2ba3c45 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -39,6 +39,7 @@
>  #include "internals.h"
>  #include "cpu-features.h"
>  #include "cpu-idregs.h"
> +#include "cpu-models.h"
>  #include "trace.h"
>  
>  /* convert between <register>_IDX and SYS_<register> */
> @@ -143,6 +144,19 @@ void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp)
>              return;
>          }
>  
> +        /*
> +         * If SVE is enabled but no vector lengths are specified, we must not
> +         * default to the host's supported lengths for named CPU models.
> +         */
> +        {
> +            ARMCPUClass *acc = ARM_CPU_GET_CLASS(cpu);
> +            if (acc->info && arm_find_model(acc->info->name)) {
> +                error_setg(errp,
> +                           "Named CPU models with SVE must set vector lengths");
> +                return;
> +            }
> +        }
> +
>          if (kvm_enabled()) {
>              /* Disabling a supported length disables all larger lengths. */
>              tmp = vq_init & vq_supported;
> @@ -822,6 +836,39 @@ void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu)
>  #define IDREG_FIELD_KEY_TO_SHIFT(key) \
>      ((uint8_t)(((uint64_t)(key)) & 0xFF))
>  
> +/**
> + * When SVE is disabled, associated bits in ZFR0 fields are also cleared,
s/are/must

> + * but named CPU models might have set values for the corresponding ZFR0
> + * fields while enabling SVE. It is pretty inconvenient for users to disable
it is not clear to me how you define SVE support in named vcpu model. Do you set the legacy composite option or do you set sve and sveX or both? This needs to be clarified.
Especially do we allow a mix of settings. While reading this I understand models set ID_AA64ZFR0 fields and you allow sve setting too.

> + * each of those fields manually.
> + * Instead, sync any ZFR0 props values we have with cpu->isar state
> + * here if SVE is disabled.
> + */
> +void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp)
"sync" does not really explain what the function does. It basically overwrites the ZFR0 fields with 0, correct?

> +{
> +    ARM64SysReg *reg = &arm64_id_regs[ID_AA64ZFR0_EL1_IDX];
> +    uint64_t zfr0;
> +
> +    if (cpu_isar_feature(aa64_sve, cpu)) {
> +        return;
> +    }
> +
> +    zfr0 = GET_IDREG(&cpu->isar, ID_AA64ZFR0);
what is the init value here? if sve was off it is 0, correct? Then why don't you simply explicitly set fields to RES0?> +
> +    for (uint32_t i = 0; i < reg->fields_count; i++) {
> +        ARM64SysRegField *field = &reg->fields[i];
> +        uint64_t key = IDREG_FIELD_KEY(field->index, field->shift);
> +
> +        if (!g_hash_table_contains(cpu->sysreg_props, GUINT_TO_POINTER(key))) {
> +            continue;
> +        }
> +
> +        g_hash_table_insert(cpu->sysreg_props, GUINT_TO_POINTER(key),
> +                            GUINT_TO_POINTER(extract64(zfr0, field->shift,
> +                                                       field->length)));
> +    }
> +}
> +
>  static ARM64SysRegField *arm_sysreg_get_field(ARM64SysReg *reg, int bit)
>  {
>      for (int f = 0; f < reg->fields_count; f++) {
> diff --git a/target/arm/internals.h b/target/arm/internals.h
> index 6bc2e5c35b..ba16ad056f 100644
> --- a/target/arm/internals.h
> +++ b/target/arm/internals.h
> @@ -1813,6 +1813,7 @@ int aarch64_gdb_get_tls_reg(CPUState *cs, GByteArray *buf, int reg);
>  int aarch64_gdb_set_tls_reg(CPUState *cs, uint8_t *buf, int reg);
>  void aarch64_add_idreg_properties(Object *obj);
>  void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp);
> +void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sme_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_pauth_finalize(ARMCPU *cpu, Error **errp);
> diff --git a/target/arm/meson.build b/target/arm/meson.build
> index dd28146c52..2a307e925f 100644
> --- a/target/arm/meson.build
> +++ b/target/arm/meson.build
> @@ -38,6 +38,7 @@ arm_system_ss.add(when: 'CONFIG_HVF', if_true: files('hyp_gdbstub.c'))
>  
>  arm_user_ss.add(files('cpu.c'))
>  arm_stubs_ss.add(files(
> +  'cpu-models-stubs.c',
>    'cpu32-stubs.c',
>    'gicv5-stubs.c',
>    'kvm-stub.c',
Eric

