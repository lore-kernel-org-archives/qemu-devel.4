Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C430606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 00:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceyrIcQB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiKqI-0000sU-AB; Mon, 28 Dec 2026 19:13:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiKqH-0000sM-26
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 19:13:29 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiKqF-0003hD-6X
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 19:13:28 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so52015425e9.3
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 16:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798503204; x=1799108004; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oGnP1guyJ6Kf5wsYhRzbq9xzAIeHxQFOk9HwBBAEihw=;
 b=ceyrIcQBXf5C7VBgWMknCtE6H0W+utOiBMs457xMUkfQgU2ADbZFAw5hM9jKUWQFfM
 IiZkfGIQPdZdjDq4as13++m1cbgGynLt6ZtghlZ1D1JSnf8DkSbjvAnthVx7230T5v6m
 ZH9GcTNQ8REn6vdG8V/Q4WAY5NKOG0eCod587uB3VwLb62pyBw9lmQQ816cG0ogmp+1Z
 Ac07F7UMm++m3+rMZvSsOBP9xIFvCddX8DfO1vlN5+tRAQ8aDg2KyuMQN97CzCZLRMRj
 3wT0ziNgg44xuT69Z0Hl9AdhkAoNOiJyjzONXjO4uSW9nu/CKNYvbm1eA1w+Df/xxdAL
 cN0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798503204; x=1799108004;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oGnP1guyJ6Kf5wsYhRzbq9xzAIeHxQFOk9HwBBAEihw=;
 b=e5+xF/jJwl9+uIJ9z/e6zBziXWm8J0NLkIMESdCUeTWB9Dg22Y8uol8iRQIATQJr40
 RbhhSUfjdi+R5QiNRWPvjZrdbSIDh1jWS2InKKYDGkSgKx5TYThedAxFIgqdON9eIeqV
 ZmtNGc2UgHsfXQNZqkYbNktQ3agjxTsIpArVcUb7Z0zI7Ylnsbzwtv+RdZnoyJIT2htL
 0xdNZJAAO0Kcug1xuz32eJj/Q31j14E4YNEEtCImfbDuyYvEN115FakozDCoIOjC77yR
 jXcmKSCaItkoa/uPyEM+efOH9b0l2swSAadCNCJO5MmVQ6pBMMhyBfw3gQF8woJ4s8XI
 b2AQ==
X-Gm-Message-State: AB4q+uHTwW2oYXiWLvr9g4mgw8JiWUPjBx9N/KqVgOHi33f1IW2BSaVh
 n8PDlgRPu9ZZJqbJo2m3kR5sweV5c21cBWEuV/WUFc7P1gTnyFzuo3oF
X-Gm-Gg: AZFdTZcrRPkAUXCgncDjSE4R4vuNeXC+Gpnm3WzLo3bCMmsV+QVgI4f6/7U4m2k6ahw
 woZF4IPe7EiByGBFJjitoUGo7E7+aXRwXZvia/JJ4buJxp/7M9jNDX9Qf8/bCAfyY50jnnLkVnl
 vbqQTyYv5ahndfv5AhG0+gevJm5R2QlXbowVgiohLZDEJ930hroclySd+MyeGXE3J6l5y6Wu7RX
 pt8mJYtmJ9ilOHLmzcbwwKOlwrfCWgZtsRlHFaw5NA+rmsfYgeUt0u9BHdUt88jtXgFpSW1PtrP
 edN9Lqki55Jk/vMMfY7t+rXLoSrRplh7hXr+xHkGYgsT0boNuxpN+8C1l0AJ7C3jQc0/fH9tHE2
 DWmZ7Dckc4ZCYK17+PyOf25/iYYtjSEZtBaFSfI/tCAgDyipzn1KqNAjts7g66G1A9s94NQcGzT
 5g1/zerar5eHhMnb6HXMk28bVDr1waPl+JmHDVWt/yYEAmFsVhJoxOlbE+VMWoNY0F9gRH8drgh
 IU8P11bhz5pyeygVA9t5Fz/K3TmjdI/kTHpS9/k3Yfothe2SocYPPjd56Jaap2uWhVMAJJRGPwf
 o8qmzOHzizUV3R6GXfeBfpThlE1AYER8E+NOjAr7wDfSf/YDgv0KC16F/QSaE8IEuDeEfuncNSI
 vjhD6MjRVcgAE6SVWcV7AgSFIoJ80JJ1uKTG72OBJS7XktyFgxAWhkZwkSqbxF2r5/01WQnzZ0Z
 kmMO+v
X-Received: by 2002:a05:600c:354a:b0:4bf:3357:2f1b with SMTP id
 5b1f17b1804b1-4bf335732f7mr103603295e9.22.1798503204291; 
 Mon, 28 Dec 2026 16:13:24 -0800 (PST)
Received: from tim-m2.local
 (dynamic-2a02-3100-5f6a-cf00-31be-5075-d821-02b1.310.pool.telefonica.de.
 [2a02:3100:5f6a:cf00:31be:5075:d821:2b1])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm37540603f8f.39.2026.12.28.16.13.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 16:13:22 -0800 (PST)
From: Tim Pambor <timpambor@gmail.com>
Subject: [PATCH 0/2] net: support modern syntax in -nic
Date: Tue, 29 Dec 2026 01:13:11 +0100
Message-Id: <20261229-modern-nic-v1-0-f5ebe653144c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDWpIY24ilgwHYxESYtIxN0Vy
 7f4/4LAXjhAlVzg+ZAgi4vI0gRobN3ASmw0oEaTIZZqXix7p5yQsoaYcl0Y1AXEYPXcy/nN6uZ
 32LuJaXsPcN8PuYCVuW4AAAA=
X-Change-ID: 20261228-modern-nic-d6cec3046204
To: qemu-devel@nongnu.org
Cc: Markus Armbruster <armbru@redhat.com>, 
 Michael Roth <michael.roth@amd.com>, Jason Wang <jasowangio@gmail.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Tim Pambor <timpambor@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=timpambor@gmail.com; helo=mail-wm1-x330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I wanted to connect the on-board NIC of a Cortex-M3 machine
(lm3s6965evb) to a unix socket. On-board NICs cannot be created with
-device, so -nic is the natural way to configure them.

-netdev accepts two syntaxes: the traditional one based on QemuOpts, and
a modern one parsed with QAPI, which is used for JSON and for the stream
and dgram backends. But -nic only supports the traditional one, so it
cannot configure stream or dgram at all:

  $ qemu-system-arm -M lm3s6965evb \
      -nic stream,server=on,addr.type=unix,addr.path=x.sock
  Parameter 'type' is missing

This series makes -nic accept the same modern syntax as -netdev,
including JSON. Existing command lines are parsed as before.

Patch 1 is a refactoring that lets callers change the parsed arguments
before visiting them. Patch 2 uses it to take out "model" and "mac",
which belong to the NIC and not to the backend.

Full CI run: https://gitlab.com/tpambor/qemu/-/pipelines/3257425585

Signed-off-by: Tim Pambor <timpambor@gmail.com>
---
Tim Pambor (2):
      qapi: split parsing out of qobject_input_visitor_new_str()
      net: accept stream, dgram and JSON syntax in -nic

 include/net/net.h                    |   1 +
 include/qapi/qobject-input-visitor.h |  16 ++++
 net/net.c                            | 139 +++++++++++++++++++++++++++++++++++
 qapi/qobject-input-visitor.c         |  42 +++++++----
 qemu-options.hx                      |   4 +-
 system/vl.c                          |   6 +-
 6 files changed, 189 insertions(+), 19 deletions(-)
---
base-commit: 90f510207ed9b3dbef2ac81bd89fcbe0e8b07093
change-id: 20261228-modern-nic-d6cec3046204

Best regards,
--  
Tim Pambor <timpambor@gmail.com>


