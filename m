Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DC4606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CSSZiRkd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Jqph7MLS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3Pn-00026t-NS; Tue, 22 Dec 2026 12:12:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg3Pm-00026Z-Mz
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:12:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg3Pl-0007Mw-3H
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:12:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797959560;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4ePH1LJQ1+13mKaC3N9Xh1p3iP+sYEsuMMQ7XEpPncw=;
 b=CSSZiRkdJZVyTmmrghnkQ68AzsYU/xezl03IcgJb6l9NNuaQHVEAnY6oXFEt0jhURZPY45
 pm3bHhSDnstvZzspd7S4Yy41b8b6FswoOkSgT64e8djKpPB6dUgo/0X2Uu7CYiZfVVxTu9
 qT6Wul7LyXvM6SBCXZ/DIbSHAD2FmKg=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-361-CypEz1XiPayba-JCCu6jNA-1; Tue, 22 Dec 2026 17:12:37 +0000
X-MC-Unique: CypEz1XiPayba-JCCu6jNA-1
X-Mimecast-MFC-AGG-ID: CypEz1XiPayba-JCCu6jNA_1797959556
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bbe929886dso13238835e9.2
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797959556; x=1798564356; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4ePH1LJQ1+13mKaC3N9Xh1p3iP+sYEsuMMQ7XEpPncw=;
 b=Jqph7MLSUOP1BH23RNIA7XvuZsPINc0wb/x+rdv9nZDRPCLqtTEZVQO+Vx89uTfCx2
 v3nB3GsCutkwue+Xx6FeB2QXa7rXs7/ZDSrqBZ26YzUc/VXutLnTS+mYpHBtx0Rvo4aE
 LN0QeUjUhZpgRpF4Zc5U/IRWtegR1ZB4mXxYF5M+KLhMwALQUmlUZc33ozxjaFAi9RI2
 zwsvqrjqj2cmxQIsvzTeiIr2yBg2M9/fEx1QUhoF53UtGYy0DynNFWKUaA4cRWtKn4hg
 F0bY7xcHKrU+UXVb2KQJhw1rmBsNLa3cFLSIYLG7gNMJycfKr3oGhvDDsLiViiDJYQf+
 y9/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959556; x=1798564356;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4ePH1LJQ1+13mKaC3N9Xh1p3iP+sYEsuMMQ7XEpPncw=;
 b=YD0mk0OCHocmrjeBRGiNtmwVMCc08pHrteFlbICUMIv9mhIpfuu9kaDVUQG5zlb16L
 QM7u7uWTeHT4/M7iKOL5hToL/HoMowPno3e/S4DOpzQ08J+yjvM19TTLbVRJ2LEhS3Yb
 9FgBc5kTFtuXJW+eVhB0tSOJWaw2DJ4+XVm5zQLrNjl12JavtyyMeF3F6BKvXpUTiWb/
 Tc2ZczlHjrbIb94HyHMh5MTi73An3NkSpQiqnIFKjraiesD67vDomnfhjHM3rKJKH0wL
 D5ZXD949Z0VaUuNco02A17naedTZXyiODi5TNTSwIZ7H/RZgLQOc3pcWRECEB8o/loh7
 H4QQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFpoJWD1ryOGfa5WgbNA94vqrevdyrYA1nQCAy2I89EfVwk7u22M07cEKOZT0s/+iMRwRdrc2qfj10n@nongnu.org
X-Gm-Message-State: AB4q+uEvxDxOPaUcDCl9WaVh1Q5w5RTjWdRTi5Z+az3Hl/6OeoC9VmGk
 SovB9W93aaXrUFh5YObC9422lqSK10DvCUt0/JyKoTCjRpENQ3ycQYNCh2BSZbBdUI24CaKqa72
 OYAD4u9GBu/H+FNsTulBLesf76qR9EHrUVTuEZDe5apQAU0jeLDl71/wp
X-Gm-Gg: AZFdTZcDqbdIE394VT2VQvsQM5BfBdvmglFX4roMHqaTvOeHN6yQH3XblPsto+4uc8W
 IMhWdJTwYqyqkYMPrYuQY6DGoFIB8xwhOFaR0PUZXBygLFii8bUTumdjXK9Z75hNpnjpk3ZFj8B
 8SA1LxhrVexf4dGuxMGcrgyG29fjG/qAqyKINJkTfHE6a5cZEVCSH6XUsFiTl8Jsl1OM8yGZpaY
 ogh5+2nv6roSUwIkPkyB6U/zdeK+j+g5NrO+ZDoNpKs4INId5Cxvx1qgy/XK+UGrLEmLagOdpix
 0Z2b2c5vXKBK8mVjgJ0zgNLAh2zGvxcNMYTXMxHrWPrardo+JYDh5rQM5QKewnZeCll5jrvE7da
 8y3gf33CfcLuDt2TyItJOdCO1hTSrTwoMj0q/46mVh/Fn2NG9PaIzMg5AkIE5IiZLZjf6SGcb5A
 AOdRJDUYnpNEUeRibOaHEXg/ZDtw==
X-Received: by 2002:a05:600d:2:b0:4bd:ca55:7187 with SMTP id
 5b1f17b1804b1-4bdcf8b7642mr41509365e9.5.1797959556359; 
 Tue, 22 Dec 2026 09:12:36 -0800 (PST)
X-Received: by 2002:a05:600d:2:b0:4bd:ca55:7187 with SMTP id
 5b1f17b1804b1-4bdcf8b7642mr41508965e9.5.1797959556019; 
 Tue, 22 Dec 2026 09:12:36 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm304489605e9.11.2026.12.22.09.12.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 09:12:35 -0800 (PST)
Message-ID: <54b394f7-49e1-4b5c-b8c2-b3c4d9d1cd2b@redhat.com>
Date: Tue, 22 Dec 2026 18:12:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 10/21] target/arm: disable PMU support for named
 CPU models
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-11-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-11-khushit.shah@nutanix.com>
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 4:39 PM, Khushit Shah wrote:
> Under KVM, the guest PMU is backed by the host PMU (event set, PMCR.N,
> and PMCEID), which may not be portable across heterogeneous hosts.
> 
> Disable PMU support for named CPU models by clearing ARM_FEATURE_PMU in
> the named-model init path so arm_cpu_post_init() does not create the
> "pmu" property.
> 
> Note that users can still enabled PMU by setting
> SYSREG_ID_AA64DFR0_EL1_PMUVer to a non-zero value with a named CPU
> model.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ---
>  target/arm/cpu-models.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> index 243efd079f..fcc7a06c36 100644
> --- a/target/arm/cpu-models.c
> +++ b/target/arm/cpu-models.c
> @@ -185,10 +185,14 @@ static void arm_named_cpu_initfn(Object *obj)
>      /* 1.b Reset ID regs */
>      reset_idregs_props(cpu);
>  
> -    /* 2. Add sveNNNN properties */
> +    /* 2. Add sveNNNN and SYSREG_ properties */
>      aarch64_add_sve_properties(obj);
>      object_property_del(obj, "sve"); /* Don't need the 'sve' prop */
>  
> +    /* Disable PMU for named CPU models. */
> +    unset_feature(&cpu->env, ARM_FEATURE_PMU);
> +    cpu->has_pmu = false;
but what about the pmu legacy composite option, does it still exist?

Eric> +
>      /* 3. Realize the model chain. */
>      arm_realize_model_chain(obj, model, &err);
>  


