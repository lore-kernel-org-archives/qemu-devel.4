Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E55D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hHYDXMVQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg1Tj-0004fH-2F; Tue, 22 Dec 2026 10:08:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhao1.liu@intel.com>)
 id 1xg1Tg-0004ey-HW
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:08:36 -0500
Received: from mgamail.intel.com ([198.175.65.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhao1.liu@intel.com>)
 id 1xg1Te-0004Q6-Ds
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:08:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797952115; x=1829488115;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=59IDsp92D64RVQn6tA3YWlJoIrs0Jr75XUDsrqaucKI=;
 b=hHYDXMVQOwEKEA9vKF8kmGfQN+bwsbb6x8ZKXf5N6xLxsW1IyLwbY/hi
 UF3EPi3cRkiaGzDigahm9bnawsOMVhgbwSsDns/mSckfImm+Nh1VuAExX
 qAG9J4xJCHHkiTxZVgj5yV050Fg0s0tJQ/pCTQMSAS74VGPrzV2wKvDNy
 dkMHxE8yVdFeVNOczOgNU9vH3O9hHne0CqXeGOO+JAeuATR+9phBr5Dr8
 8PIWmvH12pAAHWFBWNZby+l12tecWk5ne3oDvDb+AX2GuAiKQ9BH/6ULy
 vM0BLfwbj+Z9B/K5yQbnR1dqbyliePnYuDn63tqGHAdxKXiXIvo6lc7K5 w==;
X-CSE-ConnectionGUID: I4+Fxv2STpmY6Gxp/xu+Sw==
X-CSE-MsgGUID: rBEDqeUFTU2wfQGs0+YTww==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7076558"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7076558"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:08:31 -0800
X-CSE-ConnectionGUID: 4C0SMuyfRw6IO1blsmrvxg==
X-CSE-MsgGUID: VvpCRkOTSticPH7ywmsqYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18780808"
Received: from zhaoliu1-desk.sh.intel.com (HELO localhost) ([10.112.226.173])
 by orviesa005.jf.intel.com with ESMTP; 22 Dec 2026 07:08:29 -0800
Date: Tue, 22 Dec 2026 23:08:28 +0800
From: Zhao Liu <zhao1.liu@intel.com>
To: Ben Cheatham <Benjamin.Cheatham@amd.com>
Cc: pbonzini@redhat.com, mtosatti@redhat.com, qemu-devel@nongnu.org,
 kvm@vger.kernel.org, shivansh.dhiman@amd.com, babu.moger@amd.com
Subject: Re: [PATCH 2/6] target/i386: Update RAPSIZE definition
Message-ID: <ayqSbHWAKo13siuO@intel.com>
References: <20261029195623.2209-1-Benjamin.Cheatham@amd.com>
 <20261029195623.2209-3-Benjamin.Cheatham@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261029195623.2209-3-Benjamin.Cheatham@amd.com>
Received-SPF: pass client-ip=198.175.65.18; envelope-from=zhao1.liu@intel.com;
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

>  /*
> - * Return Address Predictor size. RapSize x 8 is the minimum number of
> - * CALL instructions software needs to execute to flush the RAP.
> + * Return Address Predictor size.

For bit-mask, I think it's better to clarify this is a mask, e.g, "Bit
Mask of Return Address Predictor size".

> + RapSize x Y is the minimum number of
> + * CALL instructions software needs to execute to flush the RAP, where
> + * Y is the value of CPUID_8000_0021.EBX[23:16].
>   */

I'm confused by this description. "RapSize x 8" seems correct because even
for Venice, its PPR (58264 Rev 0.50 - Nov 5, 2026, volume 1, page 136)
said:

  RapSize. Read-only. Reset: 08h. Return Address Predictor size. RapSize x
  8 is the minimum number of CALL instructions software needs to execute
  to flush the RAP. Note that the CALL instructions cannot be followed by
  RET instructions.

So RapSize can be 08h, and the original comment matches this spec. But APM
(24593, rev 3.46, volume 2, section 15.37.2) said:

  RapSize is always equal or greater than 32.

The two documents seem to conflict with each other. Am I missing
something?

And new comment itself seems inaccurate: "Y is the value of
CPUID_8000_0021.EBX[23:16]", but isn't CPUID_8000_0021.EBX[23:16] just
RapSize? In that case, RapSize × Y becomes RapSize × RapSize.

> -#define CPUID_8000_0021_EBX_RAPSIZE    (8U << 16)
> +#define CPUID_8000_0021_EBX_RAPSIZE    (0x00FF0000U)

It's better to name this as CPUID_8000_0021_EBX_RAPSIZE_MASK.

Thanks,
Zhao


