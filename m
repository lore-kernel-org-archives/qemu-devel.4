Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABE1606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cF7rYrWI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=D9hlOtTy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgK8x-0007nI-KB; Wed, 23 Dec 2026 06:04:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgK8w-0007mv-AL
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:04:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgK8t-0003jK-0q
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:04:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798023861;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ZoGkDT+89dXpkwbVvMvSM8H2vMIYKlNOyECr9P0tDGQ=;
 b=cF7rYrWIIw+gzYxPvOZz+ruFRqfYuDA2a2JM2qI0UFJ6AGCoAO6BIpX1SQTq6/vyqBVEAo
 vlugPuqTpYE6IL0SUEXUqIwacC3ODNJZACixeLdgbkqvhTA7sgVQCHmaaLcZT9F892pEy4
 A6a3/RPwLb7b/Ipvj5uyCqRvUAdKBYw=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-619-kWGeUUQyNoK2nSG2cdT9Ng-1; Wed, 23 Dec 2026 11:04:19 +0000
X-MC-Unique: kWGeUUQyNoK2nSG2cdT9Ng-1
X-Mimecast-MFC-AGG-ID: kWGeUUQyNoK2nSG2cdT9Ng_1798023858
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4efefd7bf4eso1347933f8f.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 03:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798023858; x=1798628658; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZoGkDT+89dXpkwbVvMvSM8H2vMIYKlNOyECr9P0tDGQ=;
 b=D9hlOtTybIwJ7V9TJteUZHijSGWGdqWjonP8m+zGvE+HSI7W0anRWnYQXOycUtnLkI
 3qvN2yVapjvrxqqqctn2kisD5aocHKg/aqM9zw41ka9+8ZGQ/HhT/beFTunz06NLIrxX
 LkoM0t9oZc9rsxnVqfAysGHKugGUEEScukCg8tnsViBNlyi73SZBagIlLTedtFtH/0MB
 26IriSUFsxFTHu534I61RCXdk3YRBJ2wvzw3Prgzkm0E6Ji+FnmC8u1k6wpBSqZKrOrD
 fWcdh2ovbjDXU73oMCtOzQGX5O3x9tjWAr6DDTw0dWr1ZEz8e2L3BYaaOajyQS6Bgw2d
 +6Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798023858; x=1798628658;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZoGkDT+89dXpkwbVvMvSM8H2vMIYKlNOyECr9P0tDGQ=;
 b=lHDMfAXYZeYy8KVSk1MiOYA6E5eF+UgQsTvCWbYA7iFJFPoYDGh1f67KfOpegHAHz+
 ODXdmTLO7aVTpZPF14QwS3bmQgwlaPXic6RVYuAoeOgd5o9kKU5M3iD3pCICc34lOPq0
 zKea2DgVAfvsK/LyUcspbYrUgDtbHtzuvrGBPr3gAT0AV1NCbz5JFKkB2/NQ05y8fspT
 Rpmm2MXeQ5QtXXgA2euP+a2U24XnJSScPIQMydlj0hlzNA0vJNY6d9vLZmz0Bbi50M96
 TpmOZ221VY5wfu5008xHMIro1+VMNNKIa6MERzPLVgnsa8CyOmsfzNOrBLOuE49OpLiI
 Fmew==
X-Forwarded-Encrypted: i=1;
 AL+hErE/xUx+lSzdX7q5Doq2GDN9c/bLTzcRjM9e237WQzSQ5//5RfmsYUUUGDl/hb5LWHoOsqYa7P/V1A/B@nongnu.org
X-Gm-Message-State: AB4q+uGsjO/UpllYboHZP7cvmuBS8ByfedDRWhzfRFHWMTWB+lKNOdwN
 8pB01NPl73h8Wm5HbwVVRV5Wa8Z4xJysv8zFnTwJd7tJMCEnbUdI6ZAYEJVrBQukRWmHeEqX+uu
 phO9u1emI4vwdfrsf97nmBMvlE1/gvpdXj2oUw3JZOlk82qEegaPGljsO
X-Gm-Gg: AZFdTZdZeiMrrWcTZB8kqcT0d05ALMA43L2d4kiXlXF4Fby3mU+hJ7lUmlCUEhivb9/
 el30cTnMlVbXt/qIavioJOg5YBbeyEPjEWOGufDOhzrckRJRhS4SVE9Kowo0If23u9Va3X92stU
 HuW3LpPQQKhz3pSMzGmjTU5nx+d9sMK356gq4V0qdqtqNcdEO+Il0fj2q9gGlVuyjghKW+R8Cd+
 orZ235lmF3eaXG8ipGXepLURV8LnNx0dN25Y8MdmL8tFKhD9fXMEzVFIomwRIr/zuE4JYD0vnth
 cV2FTJwLfUE+Cy4cdVX9m6zv3BqGYNkHdmCd9p6moOYgAygP3sQ0VVxnS+XSZeRA8Kjzj9+qRp7
 QMf+FbKOYINDzzXPjTVXfIzqaNcWDEiWM6+xZoG9Dr9SUFLfKTKStkIEtDYgLcWbyxGb9vlZskA
 opgKhe4EUuQ+WlDCuveoIeGzVw4g==
X-Received: by 2002:a05:6000:420a:b0:4f1:4b0c:a2d8 with SMTP id
 ffacd0b85a97d-4f14b0ca57emr773321f8f.24.1798023858023; 
 Wed, 23 Dec 2026 03:04:18 -0800 (PST)
X-Received: by 2002:a05:6000:420a:b0:4f1:4b0c:a2d8 with SMTP id
 ffacd0b85a97d-4f14b0ca57emr773265f8f.24.1798023857604; 
 Wed, 23 Dec 2026 03:04:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa439c8b8sm26266011f8f.19.2026.12.23.03.04.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 03:04:17 -0800 (PST)
Message-ID: <3b971b41-f633-4e5d-a60f-7d4a214877a0@redhat.com>
Date: Wed, 23 Dec 2026 12:04:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 18/21] target/arm: report 0 as supported for ID
 fields gated by vCPU init flags
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-19-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-19-khushit.shah@nutanix.com>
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



On 12/8/26 4:39 PM, Khushit Shah wrote:
> Features like SVE and PAuth and SVE are configured with vCPU init flags
> and hence the writable masks for those fields are 0.
> 
> The supported-values list only shows the enabled host value (e.g., 5).
> This falsely flags a model as blocked, even though the features can be
> masked by omitting those flags during vCPU initialization. For these
> fields, even if KVM reports them as non-writable, we explicitly append
> "0" to the list of supported values if the host value is non-zero.
> 
> We can only do this for SVE and PAuth as those are CPU-properties and
> MTE and EL2 while being enabled with flags, should not show support as
> those are machine controlled.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> 
> ----------------
> Changes from v4 -> v5:
> - add PerfMon to kvm_arm_field_off_via_vcpu_flags
> ---
>  target/arm/kvm.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index fe7104f295..cad4a58826 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -1338,6 +1338,28 @@ static void ranges_add(GArray *ranges, uint64_t min, uint64_t max)
>      g_array_append_val(ranges, r);
>  }
>  
> +/*
> + * Some fields are reported as non-writable by KVM but can still be
> + * disabled by not requesting the corresponding vCPU init feature flag
> + * (SVE, pauth). The supported values are derived from a scratch vCPU
> + * whose init flags may differ from the real vCPU, so for these fields
> + * '0' is a supported value in addition to the host value.
> + *
> + * Intentionally excludes EL2 and MTE as those are gated by machine
> + * properties (virtualization=, mte=).
> + */
> +static bool kvm_arm_field_off_via_vcpu_flags(const ARM64SysRegField *field)
> +{
> +    return field_matches(field, ID_AA64PFR0_EL1_IDX, "SVE")   ||
> +           field_matches(field, ID_AA64ISAR1_EL1_IDX, "APA")  ||
> +           field_matches(field, ID_AA64ISAR1_EL1_IDX, "API")  ||
> +           field_matches(field, ID_AA64ISAR1_EL1_IDX, "GPA")  ||
> +           field_matches(field, ID_AA64ISAR1_EL1_IDX, "GPI")  ||
> +           field_matches(field, ID_AA64ISAR2_EL1_IDX, "APA3") ||
> +           field_matches(field, ID_AA64ISAR2_EL1_IDX, "GPA3") ||
> +           field_matches(field, ID_DFR0_EL1_IDX, "PerfMon");
I don't really understand that patch. If the field is not writable (per the writable mask), any value different from the host one will be rejected by the host. So exposing a different value on top of the host one looks wrong to me. This is the composite legacy option that can take another value but not the SYSREG prop value, right?

Eric

> +}
> +
>  GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
>                                             uint64_t host_val)
>  {
> @@ -1349,6 +1371,13 @@ GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
>      /* A non-writable field can only ever hold the host value. */
>      if (!writable) {
>          ranges_add(ranges, host_val, host_val);
> +        /*
> +         * ...unless it is one of the fields that can still be turned off
> +         * via vCPU init flags, in which case "off" (0) is also supported.
> +         */
> +        if (host_val != 0 && kvm_arm_field_off_via_vcpu_flags(field)) {
> +            ranges_add(ranges, 0, 0);
> +        }
>          goto done;
>      }
>  


