Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A5A606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ejo8eqEq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=twlBg8QU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgMLF-00078d-Lb; Wed, 23 Dec 2026 08:25:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgMKz-0006xa-I8
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 08:25:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgMKw-0006Ui-TT
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 08:25:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798032297;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3EPLYGIGEQxGeYveoDut2IX1kxzOZCX1Qpuvpk25S8k=;
 b=Ejo8eqEqRjanP38QprrxtVbHOjaLSFV7T4VFCI+34DnphcC++8Z7a6YULaeOipxUSc3Nw+
 Vy7fYx/4bLTmssdoqhFVtM/wY7NP56pWkFlkFqQxLRZNBpXOSmvHC0a3j3y3g8GhAHKN91
 rjjjv2ztlk/vHMZ6BKFkn2Knsc4HuR0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-548-9Mn6zrUOOsGA3DeKE0pWAA-1; Wed, 23 Dec 2026 13:24:56 +0000
X-MC-Unique: 9Mn6zrUOOsGA3DeKE0pWAA-1
X-Mimecast-MFC-AGG-ID: 9Mn6zrUOOsGA3DeKE0pWAA_1798032295
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a16dc2323cso17590845e9.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 05:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798032295; x=1798637095; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3EPLYGIGEQxGeYveoDut2IX1kxzOZCX1Qpuvpk25S8k=;
 b=twlBg8QUxk2yyME5sxMrKBILaz3cJsO19WU1OAvEFb/6IzYQE/SaGDx2wUGIWBngSY
 DPlDolNeon2YcbKAunWoqkvcvBYCpz6qtsED0BBO+ITw5NiihF+WgGybiteEraFs0ops
 IPZ2ptyVR3sp6Sm4VaPcrI1VYSw7ao5FtCJAss6LBdl1i+h0e8YPNrtmkEdTUvYBSKTu
 9KR5gzgouUVCjrCP/8m+BHhml7wsJ98lDL4n6EhPBC6vVe/WimK1y1lrwBn28ciOqBa7
 9CvpmjsnTQvk5Ir/g/LvxKuM+M2fecc2j//dcrXuFWwW8qAm+ebHCi1A5AbPQQbVy7Qe
 QdhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798032295; x=1798637095;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3EPLYGIGEQxGeYveoDut2IX1kxzOZCX1Qpuvpk25S8k=;
 b=ju6kG32GUcyAnVgUDJR+Vied7t/6sMIKRDgrWGKlRJI9OSQNbiUn60IGqy9NArwuh+
 KauTRkVvAfduLD/jN2tFgbqOjx57913Rv2gBHZdHA+5Neni8u5lgZ/NS8miqZmAulh+b
 nax5/iACo7zFdrTlXwhCWNNmMzoIGjNYN+0GEeIArugIwYfJV0uoPvI7+/vwtonwNGP5
 Phi9Pm8hB81IxfRlaU2Feltd3cQ/TNKgbV9ZK82BXCS01cl1UdBaa3mLhss1HpSQYrsy
 TJHdW78yEeUp0NUb+fX9qiW825sFrlAt8kh9aQraTEgaBkAFNswvkd81m8RhVnSJI+FI
 U96Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFEvVdxYtOk8uERUfrU1CS74Lm7WXJPbks0kwv9rTOGVk30UY9a+Iblc8PJ2JALGEFIWNJ0amQbbhYK@nongnu.org
X-Gm-Message-State: AB4q+uE+y0W/3y9YuD1w9xw1+cvfzTkNjBucdmQf5kH0OuEMOtmaSuLF
 W12OnmbIAIokbQBiiwJNTDQsqY+FbkZmhz4zkaFx2IRCWTwRn/PomW4RKZx7SM74BEa0vEdn8dx
 1Qiydj2ySXsT0il0KPHrMsfTJ/O7YAmx44HQFKH4xT6cAvli/Cq3+BJTc
X-Gm-Gg: AZFdTZe04b+alTTNI9dK2z4dH54c2PGZ3fkzOSiTZxcLP6rRSEk1gF2YR24c6+bzgDJ
 p0V5x+JDP0hBeczPGdsH9MAZu+gVRHmF/FA+phmrJE0w3TH1pedR3GXep4i7i5br+y/d5Lmv46w
 SOtqfqtYz9WX65niZuzozbLxIjw7NOuL0zG3XMLNKjT1/bXUws4/hgqpM5xuPEXk1AMlPepV2Ns
 RAvXATFHHYROxs0gQ+HBqZ20sTToo+yY3qORlYGvyXIIeNC/zGeM7+ArymnFRdPzOyMshRyy6MX
 fYDDZCKs5LbVQ+KhpnW/2ElwqxIOGwpUM3c60pr6E+QCJERvNIb6lIsCTBOzL2jMrUrbx7hZeIc
 0uDqcpMVDxHd1rHOv8Pn0FithRqX0+e/qJ7vyst7SsInsrrGYPrGWL0QwIMnRh0uC1uapzrzj+u
 HSs9ZpEusTp0xEKjvY4/+/xE1huA==
X-Received: by 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id
 5b1f17b1804b1-4bdcf8bd5f0mr101876175e9.7.1798032294836; 
 Wed, 23 Dec 2026 05:24:54 -0800 (PST)
X-Received: by 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id
 5b1f17b1804b1-4bdcf8bd5f0mr101875725e9.7.1798032294416; 
 Wed, 23 Dec 2026 05:24:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm30969341f8f.23.2026.12.23.05.24.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 05:24:53 -0800 (PST)
Message-ID: <5647aca6-0775-48d7-a19a-896793583dcb@redhat.com>
Date: Wed, 23 Dec 2026 14:24:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 21/21] target/arm/qmp: hook blockers in
 query-cpu-definitions
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-22-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-22-khushit.shah@nutanix.com>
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

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Report blockers for named CPU models in query-cpu-definitions.
> 
> Efficiently do this by validating the realized ID register values
> against the host values. sveNNNN properties need special handling
> because they are not stored in ID registers. No other legacy CPU
> property needs checking as we do not install them.
> 
> This way, we need not instantiate each model to check if it can be
> realized on the host, and we also get granular information about the ID
> register fields blocking realization.
> 
> Example output of the qmp command on Grace hardware:
> 
>         [{
>             "name": "grace-v1",
>             "typename": "grace-v1-arm-cpu",
>             "unavailable-features": [],
>             "static": false,
>             "deprecated": false
>         },
>         {
>             "name": "graviton4-v1",
>             "typename": "graviton4-v1-arm-cpu",
>             "unavailable-features": [
this is not necessarily features. I would rather use blockers or incompatible-idregs

>                 "SYSREG_ID_AA64ISAR0_EL1_RNDR",
>                 "SYSREG_ID_AA64MMFR1_EL1_ECBHB"
>             ],
>             "static": false,
>             "deprecated": false
>         },...]
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> -------------
> Changes from v4 -> v5:
>  - Now consider the machine options.
>  - Populate the blockers in cpu-models.c now instead of kvm.c
>  - Rework how sveNNNN blockers are calculated.
>  - TODO: documentation.
> ---
>  target/arm/arm-qmp-cmds.c     | 49 ++++++++++++++++++++++++++-
>  target/arm/cpu-models-stubs.c |  6 ++++
>  target/arm/cpu-models.c       | 64 +++++++++++++++++++++++++++++++++++
>  target/arm/cpu-models.h       |  4 +++
>  target/arm/kvm.c              | 15 ++++++++
>  target/arm/kvm_arm.h          | 13 +++++++
>  6 files changed, 150 insertions(+), 1 deletion(-)
> 
> diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
> index 084c3f50e2..28e3c0e51e 100644
> --- a/target/arm/arm-qmp-cmds.c
> +++ b/target/arm/arm-qmp-cmds.c
> @@ -473,17 +473,64 @@ bail_out:
>  
>  static void arm_cpu_add_definition(gpointer data, gpointer user_data)
>  {
> -    ObjectClass *oc = data;
> +    ObjectClass *oc = data, *oc_host;
>      CpuDefinitionInfoList **cpu_list = user_data;
> +    Error *err = NULL;
>      CpuDefinitionInfo *info;
> +    Object *host_obj = NULL;
>      const char *typename;
> +    int fdarray[3];
> +    int fd = -1;
>  
>      typename = object_class_get_name(oc);
>      info = g_malloc0(sizeof(*info));
>      info->name = cpu_model_from_type(typename);
>      info->q_typename = g_strdup(typename);
>  
> +    /* calculate blockers */
> +    if (kvm_enabled()
> +            && !g_str_equal(info->name, "host")
> +            && !g_str_equal(info->name, "max")
> +            && arm_find_model(info->name) != NULL) {
> +        /*
> +         * Pass a host CPU object with machine defaults applied and
> +         * ID regs synced to the check function so we only need
> +         * to create it once.
> +         */

The sequence below is now repeated several times. See qmp_query_cpu_props_info in 20/21. Might be worth introducing an helper

> +        oc_host = cpu_class_by_name(TYPE_ARM_CPU, "host");
> +        if (!oc_host) {
> +            goto finish;
> +        }
> +
> +        host_obj = object_new_with_class(oc_host);
> +
> +        arm_cpu_apply_machine_defaults(host_obj);
> +
> +        arm_cpu_finalize_features(ARM_CPU(host_obj), &err);
> +        if (err) {
> +            goto finish;
> +        }
> +
> +        fd = kvm_arm_create_init_scratch_vcpu(ARM_CPU(host_obj), fdarray, &err);
> +        if (fd < 0) {
> +            goto finish;
> +        }
end of seq

> +
> +        arm_cpu_class_check_missing_features(ARM_CPU_CLASS(oc), host_obj,
> +                                             &info->unavailable_features);
> +        info->has_unavailable_features = true;
> +    }
> +
> +finish:
>      QAPI_LIST_PREPEND(*cpu_list, info);
> +    if (fd >= 0) {
> +        kvm_arm_destroy_scratch_host_vcpu(fdarray);
> +        CPU(host_obj)->kvm_fd = -1;
> +    }
> +    if (host_obj != NULL) {
> +        object_unref(host_obj);
> +    }
> +    error_free(err);
>  }
>  
>  CpuDefinitionInfoList *qmp_query_arm_cpu_definitions(Error **errp)
> diff --git a/target/arm/cpu-models-stubs.c b/target/arm/cpu-models-stubs.c
> index 72425fcc15..fda96d5b86 100644
> --- a/target/arm/cpu-models-stubs.c
> +++ b/target/arm/cpu-models-stubs.c
> @@ -11,3 +11,9 @@ const ArmNamedCpuModel *arm_find_model(const char *name)
>  {
>      return NULL;
>  }
> +
> +void arm_cpu_class_check_missing_features(ARMCPUClass *acc,
same here, not necessarily features

> +                                          Object *host_obj,
> +                                          strList **blockers)
> +{
> +}
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> index 59b29cb8e1..d501c62990 100644
> --- a/target/arm/cpu-models.c
> +++ b/target/arm/cpu-models.c
> @@ -516,6 +516,70 @@ out:
>  
>  }
>  
> +void arm_cpu_class_check_missing_features(ARMCPUClass *acc,
> +                                          Object *host_obj,
> +                                          strList **blockers)
> +{
> +    Object *obj = object_new_with_class(OBJECT_CLASS(acc));
> +    Error *err = NULL;
> +    ARMCPU *host_cpu = ARM_CPU(host_obj);
> +    ObjectPropertyIterator iter;
> +    ObjectProperty *prop;
> +
> +    if (!kvm_enabled() || !arm_find_model(acc->info->name)) {
> +        goto out;
> +    }
> +
> +    object_property_iter_init(&iter, obj);
> +    while ((prop = object_property_iter_next(&iter))) {
> +        const ARM64SysRegField *field;
> +        uint64_t model_val, host_val;
> +
> +        /* check sveNNNN properties */
> +        if (g_str_has_prefix(prop->name, "sve") &&
what if sve is off. In that case we do not need to care

> +            !g_str_equal(prop->name, "sve") &&
> +            g_ascii_isdigit(prop->name[3])) {
> +            bool model_on = object_property_get_bool(obj, prop->name,
> +                                                     &err);
> +            if (err) {
> +                goto out;
> +            }
> +            bool host_on = object_property_get_bool(OBJECT(host_cpu),
> +                                                     prop->name, &err);
> +            if (err) {
> +                goto out;
> +            }
> +
> +            if (model_on && !host_on) {
> +                QAPI_LIST_PREPEND(*blockers, g_strdup(prop->name));
> +            }
> +            continue;
> +        }
> +
> +        if (!g_str_has_prefix(prop->name, "SYSREG_")) {
> +            continue;
> +        }
> +
> +        field = prop->opaque;
> +        model_val = object_property_get_uint(obj, prop->name, &err);
> +        if (err) {
> +            goto out;
> +        }
> +        host_val = object_property_get_uint(OBJECT(host_cpu), prop->name,
> +                                            &err);
> +        if (err) {
> +            goto out;
> +        }
> +
> +        if (kvm_arm_idreg_field_is_blocked(field, model_val, host_val)) {
> +            QAPI_LIST_PREPEND(*blockers, g_strdup(prop->name));
> +        }
> +    }
> +out:
> +    error_free(err);
> +    object_unref(obj);
> +}
> +
>  void arm_register_named_cpu_models(void)
>  {
>      static ARMCPUInfo *arm_named_cpu_infos;
> diff --git a/target/arm/cpu-models.h b/target/arm/cpu-models.h
> index 144778744e..f6aeb17e54 100644
> --- a/target/arm/cpu-models.h
> +++ b/target/arm/cpu-models.h
> @@ -4,6 +4,7 @@
>  
>  #include "qapi/error.h"
>  #include "qom/object.h"
> +#include "cpu.h"
>  
>  typedef enum ArmModelPropType {
>      ARM_MODEL_PROP_BOOL,
> @@ -32,5 +33,8 @@ void arm_apply_model_props(Object *obj, const ArmModelPropValue *props,
>                             Error **errp);
>  void arm_realize_model_chain(Object *obj, const ArmNamedCpuModel *model,
>                               Error **errp);
> +void arm_cpu_class_check_missing_features(ARMCPUClass *acc,
> +                                          Object *host_obj,
> +                                          strList **blockers);
>  
>  #endif /* ARM_CPU_MODELS_H */
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index cad4a58826..83b0ca3097 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -1451,6 +1451,21 @@ done:
>      return ranges;
>  }
>  
> +bool kvm_arm_idreg_field_is_blocked(const ARM64SysRegField *field,
> +                                    uint64_t model_val,
> +                                    uint64_t host_val)
> +{
> +    g_autoptr(GArray) ranges = kvm_arm_field_get_supported_values(field, host_val);
> +
> +    for (size_t i = 0; i < ranges->len; i++) {
> +        const ArmFieldRange *r = &g_array_index(ranges, ArmFieldRange, i);
> +        if (model_val >= r->min && model_val <= r->max) {
> +            return false;
> +        }
> +    }
> +    return true;
> +}
> +
>  static int
>  kvm_arm_set_idreg_field(ARMCPU *cpu, ARM64SysRegField *field,
>                          uint64_t newfv, uint64_t *appliedfv, Error **errp)
> diff --git a/target/arm/kvm_arm.h b/target/arm/kvm_arm.h
> index fb750ceaea..b867148b5d 100644
> --- a/target/arm/kvm_arm.h
> +++ b/target/arm/kvm_arm.h
> @@ -189,6 +189,19 @@ typedef struct ArmFieldRange {
>  GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
>                                             uint64_t host_val);
>  
> +/**
> + * kvm_arm_idreg_field_is_blocked:
> + * @field: The field to check
> + * @model_val: The model value to check
> + * @host_val: The host value to check
> + *
> + * Returns true if the @model_val is blocked by the @host_val, and false
> + * otherwise.
> + */
> +bool kvm_arm_idreg_field_is_blocked(const ARM64SysRegField *field,
> +                                    uint64_t model_val,
> +                                    uint64_t host_val);
> +
>  /**
>   * kvm_arm_steal_time_finalize:
>   * @cpu: ARMCPU for which to finalize kvm-steal-time
Thanks

Eric

