Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2398606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=FR+y3I3L
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgK4q-0006Qu-13; Wed, 23 Dec 2026 06:00:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgK4i-0006QF-Mw
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:00:04 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgK4g-0003gJ-Lc
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:00:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798023599; bh=rkU6WZrA3sMuQSC3l+4rhBzmOEwOwB/oIU2ZcXSdEeA=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=FR+y3I3LB62G3ElyIXAVkeaamKqYTq1dXlsMkQ7ZcLrUm8bWBbwot80BlUdZB8jqV
 xl7K2RHwYJt3EAF0DZh034phNuAOaQZQ7fnIOoa5xH/SizFxEo6n2yfJRxxU+kaNTa
 9ahufb6T9XhoFIXHoN+wT0esrUMIwu+bBHGNOPYI=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 11:59:59 +0100 (CET)
X-EA-Auth: PmZRyM7coNz8M8GMYTND7uYTmrUayCyDL2eJyFwfKI8wf+wTf6GOC1b5BTzLG5TjxZZIKXxMD18eR/cBYvq7bDxO1ntD99BW
Message-ID: <959051fb-0440-4da0-98a8-3414303ee9a2@mailo.com>
Date: Wed, 23 Dec 2026 11:59:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/xtensa: constify internal pointers in xtensa-isa
Content-Language: en-US
To: Max Filippov <jcmvbkbc@gmail.com>, qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>
References: <20261123092955.84910-1-jcmvbkbc@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261123092955.84910-1-jcmvbkbc@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23/11/26 10:29, Max Filippov wrote:
> Constify pointers to immutable data in structures defined in
> xtensa-isa-internal.h. Constify users of these pointers. Add const to
> the return value of the public function xtensa_opcode_funcUnit_use() to
> keep const correctness.
> 
> Signed-off-by: Max Filippov <jcmvbkbc@gmail.com>
> ---
>   include/hw/xtensa/xtensa-isa.h      |  4 +--
>   target/xtensa/xtensa-isa-internal.h | 36 ++++++++++-----------
>   target/xtensa/xtensa-isa.c          | 50 ++++++++++++++---------------
>   3 files changed, 45 insertions(+), 45 deletions(-)

Tested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>



