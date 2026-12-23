Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0340D606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mk5sd9TG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgFfV-0003bR-1L; Wed, 23 Dec 2026 01:17:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhao1.liu@intel.com>)
 id 1xgFfR-0003aK-I0
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 01:17:41 -0500
Received: from mgamail.intel.com ([192.198.163.8])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhao1.liu@intel.com>)
 id 1xgFfP-0007Zr-8I
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 01:17:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798006660; x=1829542660;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=vSYHNiTT1ApHTJugLagCMn6uYfFq/oQEk8hzjiK2C2Y=;
 b=Mk5sd9TGDK5vTDbfGd4nrPLsY/6sQjrKo3s351M6hl+aZdeLvszkni5/
 vtayf8L6Cxh3p+7LIa+3/lP6Bw/T8si9usc8dPF+kzx4BiDpuxMtchJwp
 cjoHtIiBsw/iUYyv6vqh/UQRVM6rjYpkL3daEAyx0V20VjCTl9FvWkZr/
 cUQPKMucMmb66SpIlYrHYhDe9lqV+zBFfzQYuNrGL51Zu68QecYqnaxUQ
 b0r3guCbbpCGxY+XHIqd0ggtwIa3LynbvscFV83Ckzlb2QLf6jTb+Ue34
 z6yQzce61rAwZopF6f0+MtDDmh/3hhiSkkOgskoBFJekrKdxylEZRm+lb A==;
X-CSE-ConnectionGUID: ifd0jQqKQK+4DWs6r3f4VA==
X-CSE-MsgGUID: ILKLccrETUyyIwgwroIlHw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7004575"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7004575"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 22:17:36 -0800
X-CSE-ConnectionGUID: n2GMDUz2TCSod5/oOaJI0A==
X-CSE-MsgGUID: 35frExg/TnupZy9+FZtajw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19307646"
Received: from zhaoliu1-desk.sh.intel.com (HELO localhost) ([10.112.226.173])
 by orviesa002.jf.intel.com with ESMTP; 22 Dec 2026 22:17:31 -0800
Date: Wed, 23 Dec 2026 14:17:30 +0800
From: Zhao Liu <zhao1.liu@intel.com>
To: Ben Cheatham <Benjamin.Cheatham@amd.com>
Cc: pbonzini@redhat.com, mtosatti@redhat.com, qemu-devel@nongnu.org,
 kvm@vger.kernel.org, shivansh.dhiman@amd.com, babu.moger@amd.com,
 Amit Shah <amit.shah@amd.com>
Subject: Re: [PATCH 3/6] target/i386: Add getting RAPSIZE for ERAPS enabled
 guests
Message-ID: <aytnep2aCjxAA9Wn@intel.com>
References: <20261029195623.2209-1-Benjamin.Cheatham@amd.com>
 <20261029195623.2209-4-Benjamin.Cheatham@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=gb2312
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261029195623.2209-4-Benjamin.Cheatham@amd.com>
Received-SPF: pass client-ip=192.198.163.8; envelope-from=zhao1.liu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -54
X-Spam_score: -5.5
X-Spam_bar: -----
X-Spam_report: (-5.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

> diff --git a/target/i386/cpu.c b/target/i386/cpu.c
> index 3ece2e8b279f..8805657f01de 100644
> --- a/target/i386/cpu.c
> +++ b/target/i386/cpu.c
> @@ -9300,7 +9300,13 @@ void cpu_x86_cpuid(CPUX86State *env, uint32_t index, uint32_t count,
>      case 0x80000021:
>          *eax = *ebx = *ecx = *edx = 0;
>          *eax = env->features[FEAT_8000_0021_EAX];
> -        *ebx = env->features[FEAT_8000_0021_EBX];
> +
> +        if (kvm_enabled() && (*eax & CPUID_8000_0021_EAX_ERAPS)) {
> +            *ebx |=
> +              kvm_arch_get_supported_cpuid(cs->kvm_state, index, count, R_EBX) &
> +              CPUID_8000_0021_EBX_RAPSIZE;
> +        }

I think ideally we should avoid checking for specific accel in the
general code path as much as possible. Instead, it's better to use
x86_cpu_get_supported_cpuid().

The previous patch says the RAPSIZE value "may change in the
future". So if RapSize can differ between CPUs, I don't think we can
just pass the host's value to the guest unconditionally. To keep
the guest's CPUID (and behavior) the same before and after migration,
we'd have to pin RapSize explicitly, e.g. with a property like
avx10-version.

Furthermore, if we do pin the RAPSIZE, what should happen when the
guest's RapSize and the new host's RapSize don't match after migration?

Is there a case we must reject? For example, must guest RapSize be >= host
RapSize, and refuse otherwise? I couldn't find anything about this in
th commit message or docs. What the hardware actually requires should be
clarified for migration.

Different RAPSIZE values will clearly introduce complexity. I¡¯m not
sure if existing products already support different RAPSIZE values, or
if this is just a "future" issue. If it¡¯s the latter, then IMO hard-coding
a fixed value is a straightforward and clean solution. :)

Thanks,
Zhao

>          *ecx = env->features[FEAT_8000_0021_ECX];
>          break;
>      case 0x80000022:
> -- 
> 2.53.0
> 

