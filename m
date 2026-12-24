Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28180606A338
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 17:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwhBbPDQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgmjH-0003uT-7j; Thu, 24 Dec 2026 12:35:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <danielpaziyski@gmail.com>)
 id 1xgmjC-0003tp-5m
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 12:35:46 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <danielpaziyski@gmail.com>)
 id 1xgmjA-0005Xm-Fp
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 12:35:45 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd87fca09dso1289695e9.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 09:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798133743; x=1798738543; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cSzdxheljyVhAQdx2ruiGejA+/+yqOTg2cuzcezOEKE=;
 b=zwhBbPDQc2mcXa1v0Ze69s8ae+IsbN69mlWY6Hl0M1FT3U2f/w8od0jegs4rv3Pq0b
 4TsHKe514P8MLz2WvDnRnwf1LS7yJQSpC+Sxh3YkxFltlRcWd+tXDImmwhmZmBtk+SY7
 p+WTgZ3vJlf7MVpaKi5weHpV6/632l6kZES+LQUOtOOVjnugcn/mmJaHti9vt+9vAUC+
 gs0gsFbKSz5OjBjaUefAoInGopQw8Nu/WmlOCPOLxSda5hnuNY+3iCmbMsJPlDvtQAcL
 KGfxIusXiO4zSNTgDojbRKxjmJ3UCp56G2xKkcAB7BtEa8zXFXKPX/mDjqwBi89Wirqd
 1Krw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798133743; x=1798738543;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cSzdxheljyVhAQdx2ruiGejA+/+yqOTg2cuzcezOEKE=;
 b=GyTJTABpNB54bK3W4fBjiqDXNcg9qQOC/n+vAYUBgYNduuevXpuRWXZeoPgX2aCpDf
 He4vbxirMhUbjs5E1pgOFdJNZf6f8TQhj3W5/9lQLTGVTCjMGUyNzexwGwmJnRn982rD
 s68FMjaOIk3X87bMzX3rZN9d4XNnxC43cQoKu9hS1/BIBULSKrSfqN7TifU6Ky6MYRpv
 a3Kn0mZ2/Y5/v+GEPtY3NFubOCtGqIINNgc+eFuS1WI6kIC/H/ZpCAevKaYMyfo9/khZ
 e2SaHZAJJOcgFhINvOiA2hqdRyRza2/UyPxd9dT73sbaYZAXdiPbpGI7Syc0RNrpYums
 XC7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEUHNm29KV1L/P9NbY558120InKdrEB71x5qUH4eBjde07Z+TzExWCp+4trAPOLQ/ekS+yDJJyBiMdJ@nongnu.org
X-Gm-Message-State: AB4q+uFHFgfuTYzWzMpm9SG/gpbzReTr9L1uxJ2yXKvERsRp6rwg3Uha
 ttBfpjufSqucuiVVAx95mKJvNoLgG3+VfAXIhm82N5BjZsbCAjkI8/7s
X-Gm-Gg: AZFdTZfK7tlAZZCzLk30si/06kgsZVlH8Us/3Hn0/0l5lX9lQw+jLzamoFRis1Mrk38
 xfhU10nPhs8lucv+b/PELHMI3zUBiNaadV8BvsvhWo/DIJdfwm9W/ttdy0cpl7y2V8MjH7HwgnA
 FpnMAcIbDUUpGe4ogYs4t1Qo8VxekwITP7MQ3SAQGv1AsdF6r67UVHWp1V9N8nvz9K2XNH0R27T
 GK64gfhgIc6drlIj0xSFtzBQYGCcWpM1tNGyVNh31HXbD9BMJzqE6EMpjEG+RI8/j04dG5huFcq
 tm5GUHYoE/7PTGKOXF+5e04DNld9LFgwM2nXByUokLfNN3e8LXZUVlmmD1xy0+64HtT9Kh0Ed/F
 jvgKC3sqswgGTCD8eW6qKMFTc/AOd7JY9fd2VJ1fD3QwM+QzRQTo4g8iuTw5qps4EqMdJvJzOqG
 bjL410ECblNj9ba99P8IyshAab8Csq9cTnxRHc0AVcL/NRt7c6BKM30DKwk+jhyzEjp2/de30uO
 wuIXp4enJJJpQT3rrX6/PbODxvWdTUlsoMmC9AeOA0kg/DNraOxTHHM+Z6A+6LZb8xgox591grx
 znAfSbOWJvwuVN2P3McdJAWywLZfEopi3WQWiO4pjUqUH6roGCGFZRkzgKqP9K1wvUrK1RUzwox
 J+y7xBg==
X-Received: by 2002:a05:600c:4930:b0:4bb:6c01:de9c with SMTP id
 5b1f17b1804b1-4bdcf89498fmr114105595e9.2.1798133742750; 
 Thu, 24 Dec 2026 09:35:42 -0800 (PST)
Received: from AtiePC ([79.112.134.226]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d788e9sm311555995e9.5.2026.12.24.09.35.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 09:35:42 -0800 (PST)
From: Daniel Paziyski <danielpaziyski@gmail.com>
To: Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Alexander Bulekov <alxndr@bu.edu>,
 qemu-devel@nongnu.org (open list:All patches CC here)
Cc: Daniel Paziyski <danielpaziyski@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Darren Kenny <darren.kenny@oracle.com>
Subject: [PATCH 2/2] docs/qgraph: document existence of qobject passing to
 extra_device_opts
Date: Thu, 24 Dec 2026 18:35:17 +0100
Message-ID: <20261224173518.217121-2-danielpaziyski@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224173518.217121-1-danielpaziyski@gmail.com>
References: <20261224173518.217121-1-danielpaziyski@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=danielpaziyski@gmail.com; helo=mail-wm1-x333.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A qobject can now be passed to a CONSUMED_BY edge's extra_device_opts, to be
able to specify parameters for devices which take non-primitive properties.

Signed-off-by: Daniel Paziyski <danielpaziyski@gmail.com>
---
 docs/devel/testing/qgraph.rst | 11 ++++++++---
 tests/qtest/libqos/qgraph.h   |  5 ++++-
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/docs/devel/testing/qgraph.rst b/docs/devel/testing/qgraph.rst
index ca63d1ea98..305e3c4089 100644
--- a/docs/devel/testing/qgraph.rst
+++ b/docs/devel/testing/qgraph.rst
@@ -107,14 +107,19 @@ There are three types of command line arguments:
 - ``after node``   : added as additional argument to the node name.
   This argument is added optionally when creating edges,
   by setting the parameter ``after_cmd_line`` and
-  ``extra_edge_opts`` in ``QOSGraphEdgeOptions``.
+  ``extra_device_opts`` in ``QOSGraphEdgeOptions``.
   The framework automatically adds
-  a comma before ``extra_edge_opts``,
+  a comma before ``extra_device_opts``,
   because it is going to add attributes
   after the destination node pointed by
   the edge containing these options, and automatically
   adds a space before ``after_cmd_line``, because it
-  adds an additional device, not an attribute.
+  adds an additional device, not an attribute. As a special
+  case, if ``extra_device_opts`` starts with a '{', then this
+  means that the parameters are to be passed in qobject style
+  as it is done in QMP, and not as regular QEMU options, and the
+  framework will add as the "driver" argument the node's name or
+  QEMU name, as necessary.
 - ``before node``  : added as additional argument to the node name.
   This argument is added optionally when creating edges,
   by setting the parameter ``before_cmd_line`` in
diff --git a/tests/qtest/libqos/qgraph.h b/tests/qtest/libqos/qgraph.h
index 81fbfdd0e2..20892573ba 100644
--- a/tests/qtest/libqos/qgraph.h
+++ b/tests/qtest/libqos/qgraph.h
@@ -56,7 +56,10 @@ typedef void *(*QOSBeforeTest) (GString *cmd_line, void *arg);
  *                     edge, used to add additional attributes
  *                     *after* the node command line, the
  *                     framework automatically prepends ","
- *                     to this argument.
+ *                     to this argument. If this string begins
+ *                     with a '{', then the options are a qobject,
+ *                     and the "driver" argument is automatically
+ *                     added.
  * @before_cmd_line: optional additional command line for dest
  *                   edge, used to add additional attributes
  *                   *before* the node command line, usually
-- 
2.56.1


