Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ACA606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 06:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7TOuQdr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjVni-0006Bk-Rr; Fri, 01 Jan 2027 01:07:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kaloz@kernel.org>) id 1xjVng-0006BP-S7
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 01:07:40 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kaloz@kernel.org>) id 1xjVnf-0004mK-48
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 01:07:40 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 32920605DC;
 Fri,  1 Jan 2027 06:07:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81DF61F000C4;
 Fri,  1 Jan 2027 06:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798783650;
 bh=tu0bv9C5kADpLeYOBPZ/gPj/kJoW8LH9B1EcRqalPwQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=m7TOuQdrymL0SAT85ux0kFyBhJpvZ5dgoCB1lO6rWsVz8W7varC7e1cMQJbve2rUA
 nqfox0DDz4k/OGvLVj14cx4CCSziFV75w/2u3y60jhxgMi6KZsSj5zHooTC8dVDyUo
 1aFVpGaPSAX7arZRkTFxRtG1NQsp/tIFsLNMDSRyGYhPSnHGMNRl5ooXQqCvKHdqZl
 U92vTogNWRYEpRwM4ML2mZQGY94i/Nbb5nrVL3/bXlGoownkZsdl4xbaSXRaMCBJ9c
 Uo3yS8wajTQSu4fPpfzL//p5PTcWorLdOPmQBoXyJB6qRHzJ1f4MDALUnf9LxWt2Hk
 CT7FZqa33ZPxg==
From: Imre Kaloz <kaloz@kernel.org>
To: Fabiano Rosas <farosas@suse.de>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: Re: [PATCH] accel: Fix qtest deadlock during unplug
Date: Fri,  1 Jan 2027 07:07:24 +0100
Message-ID: <20270101060726.1849-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260918140037.3082357-1-farosas@suse.de>
References: <20260918140037.3082357-1-farosas@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=kaloz@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I tested this patch and it fixes the hang for me.

Base:     QEMU master 90f510207ed9
Host:     x86_64 Linux 6.12, 32 CPUs, under other load (load average
          between 17 and 27)
Compiler: gcc (Debian 14.2.0-19) 14.2.0
Targets:  ppc64-softmmu, x86_64-softmmu and s390x-softmmu,
          --enable-werror
Test:     tests/qtest/device-plug-test
          -p /ppc64/device-plug/spapr-cpu-unplug-request

Hangs without the patch: 25 in 1000 runs.
Hangs with the patch:     0 in 1000 runs.

With a delay added to the dummy vCPU loop between bql_unlock() and
sigwait() (100 ms on CPU 0, 10 ms on CPU 1), the test hung in 20 of 20
runs without the patch and in 0 of 20 runs with it.

With the patch, the whole device-plug-test passed 50 times each for
ppc64, x86_64 and s390x, and check-qtest-ppc64, check-qtest-x86_64 and
check-unit passed.

Tested-by: Imre Kaloz <kaloz@kernel.org>


Best,
Imre

