Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2661E606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=M0lpQeBS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJZS-0005tn-Ra; Wed, 23 Dec 2026 05:27:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZR-0005tb-IJ
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:27:45 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZP-0001Y8-4v
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:27:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798021661; bh=thgcmrhTR2jHyirrSMq58nuWwmGUte06Zq8K6E8vd3w=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
 MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=M0lpQeBSqjoudWTS/UkqJlRYP6tP9KnJ0ss0s1udEhsCGk1zd8sRhRSITygTEvX4Q
 TKGp/7dxygEKkKnAjNZ+w6h7lTO1YiI7tUCn0n4X12KCV9y1JJG9ODUrH6/Htl7fM+
 y5parEHSJf7maQY9Jf8SMvD/oACjqiiELfucfZbQ=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 11:27:41 +0100 (CET)
X-EA-Auth: unv5sGFhp58A6XQkIK3JC55VRtbo2WcmdpHdvqxeFJALeVTrmSDW6VEa4qu6+kA9W4n/pUAWXNbHAvMjQ+NTenh7XnPER+tN
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v2 0/7] accel/tcg: Use AES rounds in tb_hash_func() when the
 host has them
Date: Wed, 23 Dec 2026 11:27:33 +0100
Message-ID: <20261223102740.80448-1-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Since v1:
- HOST_BIG_ENDIAN (rth)

Implement Richard suggestion from [1].

A lane layout like Go aeshash.c [2] was tried and gave no
latency gain and lower throughput.

AI used for testing / benchmarking.

[1] https://lore.kernel.org/qemu-devel/80de6667-a072-4b98-9654-546c4d6b494f@linaro.org/
[2] https://raw.githubusercontent.com/golang/gofrontend/0fe7a277c5d22265a73a4d216bd5d81799634453/libgo/runtime/aeshash.c

Philippe Mathieu-Daudé (7):
  accel/tcg: Update stale TranslationBlock::jmp_lock comment
  accel/tcg: Widen TranslationBlock::flags to 64 bits
  accel/tcg: Rename tb_hash_func() cf_mask parameter to cflags
  accel/tcg: Move the xxhash TB hash to tb-hash-func.h
  tests/bench: Add tb-hash-bench
  accel/tcg: Hash upper TB flags separately in tb_hash_func()
  accel/tcg: Use AES rounds in tb_hash_func() when the host has them

 MAINTAINERS                      |   1 +
 accel/tcg/tb-hash-func.h         |  53 +++++++++
 accel/tcg/tb-hash.h              |   9 +-
 include/accel/tcg/tb-cpu-state.h |   2 +-
 include/exec/translation-block.h |   8 +-
 accel/tcg/cpu-exec.c             |   2 +-
 tests/bench/tb-hash-bench.c      | 182 +++++++++++++++++++++++++++++++
 tests/bench/meson.build          |   5 +
 8 files changed, 255 insertions(+), 7 deletions(-)
 create mode 100644 accel/tcg/tb-hash-func.h
 create mode 100644 tests/bench/tb-hash-bench.c

-- 
2.55.0




