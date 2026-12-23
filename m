Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97586606A337
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjzKHjl3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNpc-0005rs-PW; Wed, 23 Dec 2026 10:00:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpX-0005pR-Ip
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:39 -0500
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpR-0004Jh-Rw
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:38 -0500
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c59f95a796eso152507466b.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798038032; x=1798642832; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kRmpFWnDdWYCaHUMcaih8suioPghShkTxavFPdaHM0Q=;
 b=rjzKHjl3y1wHmAJHz4gJa/TMe4rVGHXqNTA7ijOVtFJDIxoWPopQ2AGFtAg+q4RHls
 JXciKiNLMp/UYF5+ZnxchI+WFS+lm8qfP5DFs8JyGKkBkqag2B23o4oG49xfU3wICLc2
 ihNxI5Pd5xakCVZSEOxAGy/hRA0ry/hlU7VldlUNTNIVFn6B49o4UGeQw+Qk2rNXl70d
 hniH1lI6G/D8hQEAMm7z8iWTZduAjcm52AZguIMBeRo8F3Z6997y6T3PP1xcToWboHjp
 P+8Q+5jQOrElwY3+OMVjXGIPuFMIyumZERYh/iuHlJZCFxILap5rMoupxrUWodZ1N1s4
 jDxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038032; x=1798642832;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kRmpFWnDdWYCaHUMcaih8suioPghShkTxavFPdaHM0Q=;
 b=yGDuJpxqRR2tYeKLUzp09KNv+Ai9BxS9qCVJP2ooIbSNM8qzfH60SvhZHb1Jf2Lo7+
 rOB0twj4bYII94lbmI170bK8A3CzhwOQK03jEYd4TG46Gd+RfnGPBlaG6B8XGH4hA3PT
 tn0Flca0HhwoWRc9shs0qnCIGx2+y59sP08ZwXscBvv/iRxOXNrgTwnyajHYKJSwDf+k
 ls0gpajZnWDwlGZhScCtKKbzPkPy2HlW6W1ZyCgZXeqbqSUhQLpLedgVsGhSBth+FEmG
 g5RHnPuSsTgujer1qZPET+gtfq+KIqzHgWnlGYMseL1vjXesu5xC2Wbqb8C4pvrWKeSY
 Gw8A==
X-Gm-Message-State: AB4q+uF2Sjt1P5ASezL8xr8Vxd8AoHhwSEFHQJrXw13SE1RkYNMqM1y+
 EDDZCu+8Ee33wou/Qzp6L1bTKKyMWXy0H7BbQJU3oeSXif3cxQeMPCHhJqr5vhwQ4Y8=
X-Gm-Gg: AZFdTZdnFSkzeWbuUQIZi4ZZfK+x8v3LxckIqqW7uigalSEkkii+viOypmCbJsY2RWd
 /fgpv0Jh1Asis12qOm3kbTZ2LD2tGvlgLfsj2wpekNoBqCSyxjp4QLD3bHPjKTSbTsSIDO4liSi
 gGJnWY9LiPcAF52ucwgR0dx82M/nR9v7RSNnTFlewE+ArHowfyshX5VvJJs4W9fTLxiMQv9eG8D
 TSPJEZz31LQpedXtfoMfQVa5xu5GNlSOefAo7fOfclt5j5B9IjubIHYKypioadtL0ADzL+3lj+G
 wZhXfOfv8Af2dpqZvFpJJsfoHsVRG+CnrPgzwca70yxf8GNeOhr0hd8sght7BmfFP6kKIWvlIs9
 AKkFEKyVEzXotiIa6Ay1AMkRSh6pYrRNPANpcD7485AZEELDI3qh6HFLsLk10gql2w3KXLD6RJr
 N2Rz0YVOrhr1wBqpYk3g395Y4kYdKB6OOuLm2A874GrdMnZ4iMDc0xChLE94nsyzk/AGbKNZADW
 QLglEPLjfyNEoBtzo4G3MiR+dHOOM97XwuuTV93EYi18020/vdi/AvGFeoXjjHko1tjFcu6q5j8
 /N184uMB6W7/Ied/eBOLk/LPZf2/j1ktofETzBEuI5ALxfgUpALovBlsEywEz4So/eOGSb9USr+
 q/HTEgnH8VBqKieBfrkJCf/+JUHZCgPeC+LfIIGI+CVYJe45ttRPc6vu3qj5J
X-Received: by 2002:a17:907:1c90:b0:c55:4945:37e4 with SMTP id
 a640c23a62f3a-c59ea82a2b5mr412874566b.32.1798038031769; 
 Wed, 23 Dec 2026 07:00:31 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm328658266b.32.2026.12.23.07.00.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:00:31 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>, Brad Smith <brad@comstyle.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org (open list:Block layer core)
Subject: [PATCH v4 03/10] iotests: fix the dd() wrapper
Date: Wed, 23 Dec 2026 15:57:34 +0100
Message-ID: <20261223145742.35177-4-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223145742.35177-1-bogorodskiy@gmail.com>
References: <20261223145742.35177-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ej1-x62a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

The dd() wrapper uses status=noxfer on Linux. It's also required on
other systems such as FreeBSD.

Rather than adding OS specific conditions, check whether dd supports
status=noxfer and append it to the command if it does.

Suggested-by: Brad Smith <brad@comstyle.com>
Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qemu-iotests/common.rc | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/tests/qemu-iotests/common.rc b/tests/qemu-iotests/common.rc
index 262fe63da8..a89aa48fb1 100644
--- a/tests/qemu-iotests/common.rc
+++ b/tests/qemu-iotests/common.rc
@@ -52,21 +52,16 @@ if ! command -v gsed >/dev/null 2>&1; then
     fi
 fi
 
+if command dd if=/dev/null of=/dev/null status=noxfer >/dev/null 2>&1
+then
+    DD_NOXFER="status=noxfer"
+else
+    DD_NOXFER=""
+fi
+
 dd()
 {
-   if [ "$HOSTOS" == "Linux" ]
-   then
-        command dd --help | grep noxfer > /dev/null 2>&1
-
-        if [ "$?" -eq 0 ]
-            then
-                command dd status=noxfer $@
-            else
-                command dd $@
-            fi
-   else
-        command dd $@
-   fi
+    command dd $DD_NOXFER "$@"
 }
 
 # poke_file 'test.img' 512 '\xff\xfe'
-- 
2.56.0


