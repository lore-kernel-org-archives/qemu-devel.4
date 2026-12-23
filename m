Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC2E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=esZB62hW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=befdqqq8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJkA-0002YH-Q6; Wed, 23 Dec 2026 05:38:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgJk7-0002Xv-LO
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:38:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgJk5-0001L1-16
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:38:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798022324;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=gCjqvh2QpfXsVlZlzsa3a0GZ15YVgQhOJwz8cBi9WIw=;
 b=esZB62hW4aIHTKQ1RZ1n+lxoij9Uo4ObFUhG4vq86k/aCh7MxNLJ5BhhIrlCCvf/frbMNr
 S+OqsdGcQxoMOb4GcTvEczSfLmlytlZRy2J9hM3L6HoFCN+Zh5Gt1sDc+tahynwtxVeC0R
 LhxHf27uubU5lrMHY0WA7p9C9xqIUiE=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-342-jAkyrl4qNSeC8SorLc4c-w-1; Wed, 23 Dec 2026 10:38:42 +0000
X-MC-Unique: jAkyrl4qNSeC8SorLc4c-w-1
X-Mimecast-MFC-AGG-ID: jAkyrl4qNSeC8SorLc4c-w_1798022320
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4eff7c3f620so1244011f8f.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 02:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798022320; x=1798627120; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gCjqvh2QpfXsVlZlzsa3a0GZ15YVgQhOJwz8cBi9WIw=;
 b=befdqqq8pnvG9syZz03tx86H9E2bWZ9YlWqrsYyDps13SuajIvXUpRRRJlsl8rkljF
 tw3TQR96crFZHfXTXmL/Yqc5WiBlq+p79HRNUybEddW5jNj0U2iw1IUKAZjis/1oDbAC
 r6a/yIkP/rWkRmBu6C7I7Ynjju90rv+831Dlgjq3wHG6Nuun+LqVbFlNs3B8JkAeo/ga
 0OM6idtQIiVv5uMVCLSCT0W3CENP1qLd2VzE3spZX5gT2IHjbrB94GHzA91Qz/MJ0eMI
 dKq7QRQqj3GrwABpQ76tk4a6h4Bcj+X5hse5dkfTR7tCppZVqyPzsK5jUvIPutoRfsPJ
 SskA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798022320; x=1798627120;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gCjqvh2QpfXsVlZlzsa3a0GZ15YVgQhOJwz8cBi9WIw=;
 b=pFGFiw3Gjw2E6LPy9HbWalnD3c7lbyYsOQoQrVWUrRe8lkBmlcsGDM0QehPBuZS76e
 Cvg8LzDtp7VHhbPJU5WTwjEbdP55rY4b2nxIKZfXcUNjzKPnb/DWLloBbgVT/D+Cn24o
 m//6bfGJkyzxqOp1bvgWbs31UV27bO/PKQGOJR87wNC8Q26VvebpW27zGuS9JZfCMsPp
 FN/TTTLisRgmi7gMCAzTeP3vYzkPtmLeljGnqTzBGC3lgmG9n/EVvBv+LeDLww68ils3
 +U3mSJY74DxzNvTVEWlKOpnCvdwdStAJsOcZazEtlN+I4dpcwzRDx8D7cD6b+eKmZNS7
 W4cg==
X-Forwarded-Encrypted: i=1;
 AL+hErGsv7J+ekj6PLe3uM2AUr99P+gXqg1sPQaFEUhpQNZSRoQUvmbIGUEcrRCCC/RykkCodYxo3EUY6Wf3@nongnu.org
X-Gm-Message-State: AB4q+uFnfCELQB20Tdx7jyIVp4/N3e2gkuuIHJHpZL7pKRmtdT1lqivA
 8nP28QEW++BCDG5qUL64h3m/nv1ouTPAJb1vaCjKbysguqowfIfZw7CytCHULfZeIuJwWJffkMp
 7wTQrKlDQtLLZ48dT13ALlnd5QCoAlZzwvQiMZMtnLFNEMUqmUR4wDtNe
X-Gm-Gg: AZFdTZfo6OQsKSpQZniPnufF87ZbBZI18w+FK1i66tK9A2KgwpYPRuW0TIg1FIYt3C/
 8bK4wMtCWDrZGPRiZ5Uitd1LifkAX1JpSKqulEdoat13dGy7DNcn8eiqqkNsWeaP9RfgVSbIzfJ
 YjqZuvHZR9qnZOWr7/qawcV/7YGBmVVvWwnAzK5MBJ6A2A8XdabxDS/QIhFQi19kYUqRK1L1wYb
 E2xkEgfT+zQ5z28HBwsdRnx8Rt4sSSv/dfFwkaOWDz+ptLjKzweECGRZ5odP3mOdHjBjaLO8w8n
 TNV4W17anYzY6jUvDzZvood2cTZ10JrNWIrB5jgJSl+8Jtp57Txb0dz5LiQA1gtn2VpkiKvo8AK
 Mht1JEssswK95kXttf4K4zGo2GfXxfCFhf1RY0hPBiE2sCxn6CNY8n5K0EQUxl2QBTNVaS4vo7R
 CP3LZtCjgttBKW794BrFvm4H6OrQ0=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id
 5b1f17b1804b1-4bdcf895a1dmr99112555e9.7.1798022320168; 
 Wed, 23 Dec 2026 02:38:40 -0800 (PST)
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id
 5b1f17b1804b1-4bdcf895a1dmr99112055e9.7.1798022319797; 
 Wed, 23 Dec 2026 02:38:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm129793175e9.0.2026.12.23.02.38.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 02:38:39 -0800 (PST)
Message-ID: <36b6206c-9ac4-4370-a549-8f2f0a841bd2@redhat.com>
Date: Wed, 23 Dec 2026 11:38:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 17/21] target/arm/kvm: compute host-supported
 values for ID register fields
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-18-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-18-khushit.shah@nutanix.com>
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Add kvm_arm_field_get_supported_values() which, for a given ID register
> field, builds the set of values KVM allows it to take on the given host.
> 
> Non-writable fields are pinned to the host value. Writable fields follow
> their per-field constraints. This function must be updated when KVM
> starts exposing a new writable field that is not lower-safe (which
> should be an exception than a norm); hence the special handling of
> TGranX_2/SpecSEI/L1Ip/MIDR/REVIDR/AIDR.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> -------------------
> Changes from v4 -> v5:
> - Directly return GArray from kvm_arm_field_get_supported_values
>   and directly take in the host_val.
> - Not adding yet another list of QEMU writable register as a case of
>   non-lower safe field becoming writable is rare.
> ---
>  target/arm/kvm-stub.c |   6 +++
>  target/arm/kvm.c      | 112 ++++++++++++++++++++++++++++++++++++++++++
>  target/arm/kvm_arm.h  |  16 ++++++
>  3 files changed, 134 insertions(+)
> 
> diff --git a/target/arm/kvm-stub.c b/target/arm/kvm-stub.c
> index 4c5b68d608..4e2c842585 100644
> --- a/target/arm/kvm-stub.c
> +++ b/target/arm/kvm-stub.c
> @@ -142,3 +142,9 @@ void kvm_arm_destroy_scratch_host_vcpu(int *fdarray)
>  {
>      g_assert_not_reached();
>  }
> +
> +GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
> +                                        uint64_t host_val)
> +{
> +    g_assert_not_reached();
> +}
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index ccf444ffe2..fe7104f295 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -1310,6 +1310,118 @@ bool kvm_arm_cpu_post_load(ARMCPU *cpu)
>      return true;
>  }
>  
> +static bool field_matches(const ARM64SysRegField *field,
> +                          ARMIDRegisterIdx index, const char *name)
> +{
> +    return field->index == index && g_str_equal(field->name, name);
> +}
this is not kvm specific. Can be moved in target/arm/cpu-idregs.h

> +
> +static bool arm_field_is_signed(const ARM64SysRegField *field)
> +{
> +    return field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran4")    ||
> +           field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran64")   ||
> +           field_matches(field, ID_MMFR0_EL1_IDX, "InnerShr")      ||
> +           field_matches(field, ID_MMFR0_EL1_IDX, "OuterShr")      ||
> +           field_matches(field, ID_AA64DFR0_EL1_IDX, "DoubleLock") ||
> +           field_matches(field, ID_AA64DFR0_EL1_IDX, "PMUVer")     ||
> +           field_matches(field, ID_DFR0_EL1_IDX, "PerfMon")        ||
> +           field_matches(field, ID_AA64PFR1_EL1_IDX, "MTE_frac")   ||
> +           field_matches(field, ID_AA64MMFR4_EL1_IDX, "E2H0")      ||
> +           field_matches(field, ID_DFR1_EL1_IDX, "MTPMU")          ||
> +           field_matches(field, ID_AA64PFR0_EL1_IDX, "FP")         ||
> +           field_matches(field, ID_AA64PFR0_EL1_IDX, "AdvSIMD");
> +}
same

> +
> +static void ranges_add(GArray *ranges, uint64_t min, uint64_t max)
> +{
> +    ArmFieldRange r = { .min = min, .max = max };
> +    g_array_append_val(ranges, r);
same

> +}
> +
> +GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
> +                                           uint64_t host_val)
> +{
> +    bool is_signed = arm_field_is_signed(field);
> +    GArray *ranges = g_array_new(false, false, sizeof(ArmFieldRange));
> +    bool writable = extract64(arm64_id_regs[field->index].writable_mask,
> +                              field->shift, field->length) != 0;
> +
> +    /* A non-writable field can only ever hold the host value. */
> +    if (!writable) {
> +        ranges_add(ranges, host_val, host_val);
> +        goto done;
> +    }
> +
> +    if (field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran4_2")  ||
> +        field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran16_2") ||
> +        field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran64_2")) {
> +        /* Either support the host value or the "off" value */
> +        ranges_add(ranges, host_val, host_val);
> +        if (host_val != 1) { /* 1 = "off" */
> +            ranges_add(ranges, 1, 1);
> +        }
> +    } else if (field_matches(field, CTR_EL0_IDX, "L1Ip")) {
> +        /* Only safe to downgrade to VIPT, other values are reserved. */
what do you mean by reserved? 0 is reserved but others are not.

> +        ranges_add(ranges, host_val, host_val);
> +        if (host_val != 2) { /* 2 = "VIPT" */
For all those special handlings, can you explain where the safe policy comes from?

> +            ranges_add(ranges, 2, 2);
> +        }
> +    } else if (field_matches(field, ID_AA64MMFR1_EL1_IDX, "SpecSEI") ||
> +               field_matches(field, ID_MMFR4_EL1_IDX, "SpecSEI")) {
> +        /* It is safe to upgrade SpecSEI to 1, other values are reserved. */
same question here

> +        ranges_add(ranges, host_val, host_val);
> +        if (host_val != 1) {
> +            ranges_add(ranges, 1, 1);
> +        }
> +    } else if (field->index == MIDR_EL1_IDX ||
> +               field->index == REVIDR_EL1_IDX ||
> +               field->index == AIDR_EL1_IDX) {
> +        /*
> +         * No restriction on value that can be set for implementation ID
> +         * registers fields.
> +         */
> +        uint64_t max = 0;
> +        if (field->length == 64) {
> +            max = ~0ULL;
> +        } else {
> +            max = (1ULL << field->length) - 1;
> +        }
> +        ranges_add(ranges, 0, max);
> +    } else {
> +        /*
> +         * After handling the special cases, other writable fields are
> +         * either lower-safe or signed lower-safe.
> +         */
> +        if (field->arch_value_ranges_count) {
> +            for (uint32_t i = 0; i < field->arch_value_ranges_count; i++) {
> +                const ARM64SysRegArchValueRange *r =
> +                    &field->arch_value_ranges[i];
> +
> +                if (is_signed) {
> +                    for (uint64_t av = r->lo; ; av++) {
> +                        int64_t v = sextract64(av, 0, field->length);
> +                        int64_t hv = sextract64(host_val, 0, field->length);
> +
> +                        if (v <= hv) {
> +                            ranges_add(ranges, av, av);
> +                        }
> +                        if (av == r->hi) {
> +                            break;
> +                        }
> +                    }
> +                } else if (r->lo <= host_val) {
> +                    ranges_add(ranges, r->lo, MIN(r->hi, host_val));
> +                }
> +            }
> +        } else {
> +            g_assert(!is_signed); /* No signed field with no arch vals */
> +            ranges_add(ranges, 0, host_val);
> +        }
> +    }
> +done:
> +    return ranges;
> +}
> +
>  static int
>  kvm_arm_set_idreg_field(ARMCPU *cpu, ARM64SysRegField *field,
>                          uint64_t newfv, uint64_t *appliedfv, Error **errp)
> diff --git a/target/arm/kvm_arm.h b/target/arm/kvm_arm.h
> index 7b9cf8a733..fb750ceaea 100644
> --- a/target/arm/kvm_arm.h
> +++ b/target/arm/kvm_arm.h
> @@ -173,6 +173,22 @@ int kvm_arm_read_sys_reg64(int fd, uint64_t *val,
>   */
>  void kvm_arm_add_vcpu_properties(ARMCPU *cpu);
>  
> +typedef struct ArmFieldRange {
> +    uint64_t min;
> +    uint64_t max;
> +} ArmFieldRange;
you can directly use struct Range  in include/qemu/range.h

I can do the same in 
b3b8de5d2854  arm/cpu: Add infra to handle generated ID register definitions instead of using ARM64SysRegArchValueRange

> +
> +/**
> + * kvm_arm_field_get_supported_values:
> + * @field: The field to get the supported values for
> + * @host_val: The host value for the field
> + *
> + * Returns a GArray of ArmFieldRange structs representing the supported
> + * values for the @field
> + */
> +GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
> +                                           uint64_t host_val);
> +
>  /**
>   * kvm_arm_steal_time_finalize:
>   * @cpu: ARMCPU for which to finalize kvm-steal-time

Thanks

Eric


