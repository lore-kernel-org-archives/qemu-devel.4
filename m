Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B097606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DfqSwAWE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=slF40CWm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgM6X-0002nX-1B; Wed, 23 Dec 2026 08:10:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgM67-0002mI-8P
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 08:09:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgM63-0004HD-MP
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 08:09:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798031373;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rFKLgJdmVTOfdGJbppEY3YEhg0i6E/8kP+DSkELkotQ=;
 b=DfqSwAWEF4mxM6xmBuReWgGZ8R42mJmxIzq55Sz+8Bn4sVL39bGT9SqX11uWbcQsIE+VY2
 uB/+y9eEQgHNOXeLRKKwgxjVYOUDuQ+Hjp5zZIBtpEqRO/1AttPP/XdVMLwF/4cK05xB0b
 ioyUFHTBFYg47VGCK/22cGYoEWBRbkE=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-psJio80TMqK5O1jFCRwU3g-1; Wed, 23 Dec 2026 13:09:31 +0000
X-MC-Unique: psJio80TMqK5O1jFCRwU3g-1
X-Mimecast-MFC-AGG-ID: psJio80TMqK5O1jFCRwU3g_1798031370
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4efaef411ebso1130283f8f.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 05:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798031370; x=1798636170; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rFKLgJdmVTOfdGJbppEY3YEhg0i6E/8kP+DSkELkotQ=;
 b=slF40CWmJZzH4w+Tz+GoD82FAXaEJj+An1AvhgcC5sFIrwlgOJw57xhdXZaZUmy7z8
 3tLgXvOHsnSIjt4Vs+rExvVoVw/NM4h9iKjFQqs/EuDMB9HoAFpbQuHdoNeRZNtNF4wf
 HFgTATh6WP9gTIQKe3Za2UlvprhsxQoqwI3GfYwoyF9TwcUZ+/EoZm7PlqzCzVwhCTUZ
 W+JDCN4arLk2rGzH3W8uTIy4iOc9BEeZD99nCYWHsQsxXY5PXeuHs0JU68oneO7qbD2m
 vrMFaHcyKu2MRgY+KkSTcbTg2lbIlCcau5CUJrUlupzq1QwWH09/Q5GZ5sErtRx3V4wb
 Qx6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798031370; x=1798636170;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rFKLgJdmVTOfdGJbppEY3YEhg0i6E/8kP+DSkELkotQ=;
 b=cjJCze1ydF3c7/4sSy8xMF5nqR5MpuCyd3f6r311O4Z6raay5NVRPd6pqVMka4ru7t
 UXqW2DXi8yHtydYdxOzB9lwxey0ND3NbzN0sRQ/sgG12dIcfdm8a8MRg4vSwW11T4Kmm
 mT4c8EGqXfccPhfpmExiSYEOotQLTw1h2pmOZmb6cHfV3gNNPUD8d26FJoFKAF8YxDAO
 tzVFjUa63dmiyDgOKI1U8Fb+ion95GuMwvEO4RN25gw5nCjNWY29duKs/vQY9BidoUSL
 JLWWDiCJ+unyIkwXN2/NjV6MXMeCQ3u1lyk7BhBc2d3MIZK2rSqCY7eyYlnaqlE2KeIN
 gvJw==
X-Forwarded-Encrypted: i=1;
 AL+hErGRS2q74W5Bi34VDs48155/IfKPo0yyKuEdq54SdOYPo/6w66MuEFRvaGJzARGeJJLodnWpMk2yMPaE@nongnu.org
X-Gm-Message-State: AB4q+uFFEc4c9xAiqQdd3MAi3zxsCCQ0F5YaSFzOnaCSDiLhY0tBoCNQ
 Uj9shHK9x+owySw8qKvVx1ovoiaEVc8BsHrvPiJdkDwB4ohVOveK+FkGZSadPtIsc//agV5zHtK
 764zeZbIV8Rag+vjf8TSWm2Rm+BGH2DaZTQ+nqrQXBT4076H4nkThnZ3P
X-Gm-Gg: AZFdTZdKy5eqQHhh0tE26sWPL2AAMHMQSvVtJY1sXzh7dGIzyQdQ9J9eSjyP/vSldeM
 4KoouTkNrnZfc20CPka9YjV87yQKXe6rmK8KI/Jy1WC3LZzEkJvzR9nRrZI+0H7bDQoeHq+9/Le
 vGEDowD2LJI1+GW+j1H/mXowWxlbeZwFKEZaeMulRACUJ0KDJL0e6tKPJtNJO9cBVbHhl2wIs5j
 F3sDAQ59kkvCF6SdRfMosbykGgpDn4q6AfQT8tCRjspf+dxlPvWbkRbOyl+IPu2TOVe3JKdI9bA
 Y5rXwWiIPkrpyXoT1M8Z9ptHmF999rz093SllYuoIgrlaljJSEQAAW2KKXusSpT5bxT5yowLO9n
 icB/VWlVOGpTZ7xNpc+RQ/mcPCFs6DSCMl03BG90RNF9zUDM073IS1X4pu8mDHTw1rlCVe1T3pP
 EOC7rzw5QHeZI6ls5IaYjAYKzl8Q==
X-Received: by 2002:a05:6000:41d1:b0:4a7:5115:22c8 with SMTP id
 ffacd0b85a97d-4f00e1d855cmr10256191f8f.48.1798031370413; 
 Wed, 23 Dec 2026 05:09:30 -0800 (PST)
X-Received: by 2002:a05:6000:41d1:b0:4a7:5115:22c8 with SMTP id
 ffacd0b85a97d-4f00e1d855cmr10256137f8f.48.1798031370074; 
 Wed, 23 Dec 2026 05:09:30 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff9fd21dasm13422876f8f.47.2026.12.23.05.09.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 05:09:29 -0800 (PST)
Message-ID: <ea395dcb-a600-42a1-8dc3-ff8e57bfe0b1@redhat.com>
Date: Wed, 23 Dec 2026 14:09:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 20/21] target/arm/qmp: implement
 query-cpu-props-info for KVM
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-21-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-21-khushit.shah@nutanix.com>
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
> Implement query-cpu-props-info for ARM64/KVM by creating a temporaray
temporary

> "host" CPU object, applying current machine defaults and finalizing
> CPU features.
Why does it apply only on host. Shouldn't it also apply to named models?> 
> For numeric SYSREG_ properties, report the host-supported value ranges
> computed by kvm_arm_field_get_supported_values(). For boolean
> properties, report what the values are supported with the current host
what values?

> CPU snapshot.
> 
> NOTE: This only give per-field/property supported values and does not
> imply that all combinations of the supported values are supported. For
> example, .SVE may say 0 and 1 as supported, while ZFR0 fields also says
> 0 and 1 as supported. Now, combination of SVE=0 while some ZFR0 field
> != 0 is obviously not supported.
> 
> The final check if the full requested state is supported or not should
> be done with cpu-model-expansion or the management layer should be smart
> enough to infer these dependencies.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ------------
> Changes from v4 -> v5:
> - Now use arm_cpu_apply_machine_defaults() and
>   kvm_arm_create_init_scratch_vcpu().
> - Fix aarch64 and kvm-* cpu props handling.
> ---
>  target/arm/arm-qmp-cmds.c | 113 ++++++++++++++++++++++++++++++++++++++
>  1 file changed, 113 insertions(+)
> 
> diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
> index 9b24bde450..084c3f50e2 100644
> --- a/target/arm/arm-qmp-cmds.c
> +++ b/target/arm/arm-qmp-cmds.c
> @@ -117,6 +117,119 @@ static void arm_cpu_apply_machine_defaults(Object *obj)
>      }
>  }
>  
> +
> +CpuPropertyInfoList *qmp_query_cpu_props_info(Error **errp)
> +{
> +    CpuPropertyInfoList *head = NULL;
> +    ObjectPropertyIterator iter;
> +    ObjectProperty *prop;
> +    Error *err = NULL;
> +    ObjectClass *oc;
> +    Object *obj;
> +    int fdarray[3];
> +    int fd = -1;
> +
> +    if (!kvm_enabled()) {
> +        error_setg(errp, "query-cpu-props-info requires KVM");
> +        return NULL;
> +    }
> +
> +    oc = cpu_class_by_name(TYPE_ARM_CPU, "host");
> +    if (!oc) {
> +        error_setg(errp, "The 'host' CPU type is not available");
> +        return NULL;
> +    }
> +
> +    /* Spin up a scratch "host" vCPU object and walk its QOM properties. */
> +    obj = object_new_with_class(oc);
> +
> +    arm_cpu_apply_machine_defaults(obj);
> +
> +    arm_cpu_finalize_features(ARM_CPU(obj), &err);
> +    if (err) {
> +        error_propagate(errp, err);
> +        object_unref(obj);
> +        return NULL;
> +    }
> +
> +    fd = kvm_arm_create_init_scratch_vcpu(ARM_CPU(obj), fdarray, errp);
> +    if (fd < 0) {
> +        goto bail_out;
> +    }
> +
> +    object_property_iter_init(&iter, obj);
> +    while ((prop = object_property_iter_next(&iter))) {
> +        CpuPropertyInfo *info;
> +
> +        if (g_str_has_prefix(prop->name, "SYSREG_")) {
> +            const ARM64SysRegField *field = prop->opaque;
> +            CpuPropertyValueRangeList *ranges = NULL;
> +            size_t k;
> +            uint64_t host_val = extract64(ARM_CPU(obj)->isar.idregs[field->index],
> +                                          field->shift, field->length);
> +            g_autoptr(GArray) vs = kvm_arm_field_get_supported_values(field,
> +                                    host_val);
> +
> +            info = g_new0(CpuPropertyInfo, 1);
> +            info->name = g_strdup(prop->name);
> +            info->type = CPU_PROPERTY_TYPE_NUMBER;
> +
> +            for (k = 0; k < vs->len; k++) {
> +                ArmFieldRange *src = &g_array_index(vs, ArmFieldRange, k);
> +                CpuPropertyValueRange *r = g_new0(CpuPropertyValueRange, 1);
> +
> +                r->min = src->min;
> +                r->max = src->max;
> +                QAPI_LIST_PREPEND(ranges, r);
> +            }
> +            info->u.number.supported_values = ranges;
> +        } else if (g_strv_contains(cpu_model_advertised_features, prop->name)) {
> +            bool cur = object_property_get_bool(obj, prop->name, &error_abort);
> +            boolList *values = NULL;
> +            bool support_false;
> +            bool support_true;
> +
> +            info = g_new0(CpuPropertyInfo, 1);
> +            info->name = g_strdup(prop->name);
> +            info->type = CPU_PROPERTY_TYPE_BOOLEAN;
> +
> +            if (g_str_equal(prop->name, "aarch64")) {
> +                support_true = true;
> +                support_false = kvm_arm_aarch32_supported();
> +            } else if (g_str_equal(prop->name, "kvm-steal-time")) {
> +                support_false = true;
> +                support_true = ARM_CPU(obj)->kvm_steal_time != ON_OFF_AUTO_OFF;
> +            } else if (g_str_has_prefix(prop->name, "kvm-no-adjvtime")) {
> +                support_false = true;
> +                support_true = true;
> +            } else {
> +                /* Other legacy props, "off" is always supported */
> +                support_false = true;
> +                support_true = cur;
> +            }
> +
> +            if (support_false) {
> +                QAPI_LIST_PREPEND(values, false);
> +            }
> +            if (support_true) {
> +                QAPI_LIST_PREPEND(values, true);
> +            }
> +            info->u.boolean.supported_values = values;
> +        } else {
> +            continue;
> +        }
> +
> +        QAPI_LIST_PREPEND(head, info);
> +    }
> +bail_out:
> +    if (fd >= 0) {
> +        kvm_arm_destroy_scratch_host_vcpu(fdarray);
> +        CPU(obj)->kvm_fd = -1;
> +    }
> +    object_unref(obj);
> +    return head;
> +}
> +
>  CpuModelExpansionInfo *
>  qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
>                                    CpuModelInfo *model,

Thanks

Eric

