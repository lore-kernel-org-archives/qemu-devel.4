Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE03F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BSriiEqn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg0Fl-0005lc-TC; Tue, 22 Dec 2026 08:50:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhao1.liu@intel.com>)
 id 1xg0Fj-0005l7-Js
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 08:50:07 -0500
Received: from mgamail.intel.com ([198.175.65.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhao1.liu@intel.com>)
 id 1xg0Fh-00048n-5m
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 08:50:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797947405; x=1829483405;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=RLPFHpbUI74M4VDpiVa2/q+xmQ09TPFFTxuBFEPdXHI=;
 b=BSriiEqnueFIP7oCiVDzFNZdOhAij7+JlqYiDPNQizJYtWAP1VB4ls9q
 8dL+PJCvK92e8oAg4g+WVXfLrDWjceBXc9gqKPEoIS5WXSMbZxK9fuMSz
 NSblqnxLeaWdqwk7xxwjJvneP0fseX6TPEqTL0UoYGzJQpfqMo8GT0u6Z
 h+mul8LmDxwM/LUzSbfglYQSh7pnY/pOzvymvtr6QOqp4PaiyV9EqFiRJ
 CXUibBVNXh3jlThDQ0ph9W5ir/eRpSJCa+oEdSxxrlTJctrNy7SQxq9bN
 3oQmz3MnaAC2qSM/0PQSnNOhc4Ayl5lc9rT8UwaRPsdxC4ko2cMZc0iM0 g==;
X-CSE-ConnectionGUID: OI5hIO0qTpScs7rNxdrfUQ==
X-CSE-MsgGUID: OK10t8h1SgGaQKe6V2EVtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7057620"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7057620"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:50:02 -0800
X-CSE-ConnectionGUID: MxlIkRCJQ9ikNS4qQtgQ5A==
X-CSE-MsgGUID: bgFojDEXQO6J/qXz1yaOTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19134657"
Received: from zhaoliu1-desk.sh.intel.com (HELO localhost) ([10.112.226.173])
 by fmviesa005.fm.intel.com with ESMTP; 22 Dec 2026 05:50:00 -0800
Date: Tue, 22 Dec 2026 21:49:58 +0800
From: Zhao Liu <zhao1.liu@intel.com>
To: Ben Cheatham <Benjamin.Cheatham@amd.com>
Cc: pbonzini@redhat.com, mtosatti@redhat.com, qemu-devel@nongnu.org,
 kvm@vger.kernel.org, shivansh.dhiman@amd.com, babu.moger@amd.com,
 Nikunj A Dadhania <nikunj@amd.com>
Subject: Re: [PATCH 1/6] target/i386: Add AVX512 Bit Matrix Multiply (BMM)
 support
Message-ID: <ayqABmka1YatgEsA@intel.com>
References: <20261029195623.2209-1-Benjamin.Cheatham@amd.com>
 <20261029195623.2209-2-Benjamin.Cheatham@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261029195623.2209-2-Benjamin.Cheatham@amd.com>
Received-SPF: pass client-ip=198.175.65.15; envelope-from=zhao1.liu@intel.com;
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Oct 29, 2026 at 02:56:18PM -0500, Ben Cheatham wrote:
> Date: Thu, 29 Oct 2026 14:56:18 -0500
> From: Ben Cheatham <Benjamin.Cheatham@amd.com>
> Subject: [PATCH 1/6] target/i386: Add AVX512 Bit Matrix Multiply (BMM)
>  support
> X-Mailer: git-send-email 2.53.0
> 
> From: Nikunj A Dadhania <nikunj@amd.com>
> 
> Add the AVX512 Bit Matrix Multiply feature flag at CPUID leaf
> 0x80000021_EAX[23], enabling guests to detect and use BMM instructions
> for accelerated bit matrix multiply operations. Add the "avx512-bmm"
> feature name to allow QEMU to expose this capability when available on
> the host.
> 
> Details for the instructions made available by this bit can be found
> here:
> 
> Link: https://docs.amd.com/v/u/en-US/69192-PUB
> 
> Signed-off-by: Nikunj A Dadhania <nikunj@amd.com>
> Signed-off-by: Ben Cheatham <Benjamin.Cheatham@amd.com>
> ---
>  target/i386/cpu.c | 2 +-
>  target/i386/cpu.h | 2 ++
>  2 files changed, 3 insertions(+), 1 deletion(-)

Reviewed-by: Zhao Liu <zhao1.liu@intel.com>


