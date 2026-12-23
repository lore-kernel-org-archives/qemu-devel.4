Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20486606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eoo7jTWC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNpy-0005vH-1a; Wed, 23 Dec 2026 10:01:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpX-0005pl-Sb
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:40 -0500
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpT-0004KC-Rw
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:39 -0500
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c5690bc00e9so324667366b.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798038034; x=1798642834; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/2eG+ft6HISlNKo2P344ky+Xu4IplgTfjqoGwGVa/yI=;
 b=Eoo7jTWCchGbZxID0Cs0v5HQTV2IuFAPQLQ3UT77l1rf2Ztc+ZbGGGgoB66B2yPDGd
 HP2m1QbLIOVW1ag5pJG4kEC1nbRHwyo5YSrGmHDFb+KhdmmTWO5hdb3flIco7owqEsKZ
 77gvZWnNjUaX1f50xUpfLB/Z2oFGhp8q6dqnVcqahhRnEPkltEFIK9M2wrtt7ITuuRTH
 uweb7kW616ISMz1VOIVBdJzYrgTJkNCiug6LJkCnAYAYH8u/Jj/DclvewQk5lgB/1AfA
 KF4MItRPHU44/9vMhe4FMR+dN7JC3AJiYwSQeg8zQbD4Chg0s8eUOJoJ1+GoAnYG7cGB
 aACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038034; x=1798642834;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/2eG+ft6HISlNKo2P344ky+Xu4IplgTfjqoGwGVa/yI=;
 b=G1Rddc2s7BkDdlMPl1yMEeZjgtwcctXQQEM1Y14s/xJRnGfW7CfE4QinMoCmRn05c7
 Tih2951YO6c2SLLCcF+LRaMTo2EhWw61bCKMpbMkD87khMvOzszOFTwA6yjWZKBqjEJ+
 oC9MshlXh/Vl0N00QQH03k3ICdXaxoMaenJBdahGOdJ9uudJqBQhxBKExcSosyXShjUa
 XwsnEpBT3kGAPFHvugOeF/CShl42xB3756FJz3A6qioKTHmG/unpVh4IDeI9l//L51m6
 YE2FWdUguDXZeHBLiradvb5wtEhXnMfr7teaZWvHNVUWzj9AcGVpjnd2kxtqMlH3CtHU
 P6Cg==
X-Gm-Message-State: AB4q+uHzuGa9Uelsm77Xa/F6D/k4rgN4JqywDJSqKNBTYtzIDErm7uRM
 ArNrFlyCdV+QI+7APooj4fwGNFrMQJKyZ8sgBcnzprjvjkmiXt6S5pwCkSqavWlVBG0=
X-Gm-Gg: AZFdTZdCJaRbF+pEjt4JlwZ4p9Q3jiajk3m9jiKK8QkgNtpiaDVvjj4NB1ulPM5feE8
 OOE5qBsx4iLvbEdi/sZcdRWTTtFuj5zgqlM0GJre2tINi0fsA0dsXKai61MLgcH9xTntMxSaThL
 cP2GwUi8kdCFABwgPYNt+eeTsixh3kjPcKz7baRt3osMp+5CY3NH+BKhGtnDRQ/I2J/+AL+Ij/L
 N7OGYwWF+TLNMiMOHVcocxkoVs1LwPE5mxC8CXSZupYFWhCMxKuBXSkDiJlx7DCiRwPwFCO26yW
 DownKzhaJ6Aebl64W95+cVdKaVWfSnekEvz9LGCJ4NPk0/W9ThDfcMJY3S+yMSDqtdXfvWEVpr8
 rQS8uA1zoqqgy6NTnEEYDPMPLcc14A7icSri+9d15undq5RgOj2aCn136C7Y/OBdCwfHsVX9LaG
 Xm5B/P284/7LjLdrUW0qKomqwfopoUa3CoT35f7DNL0jHJDqpKcsrNSItsq50ZPy2vuBrY6BfWX
 Rhx1R2d4SarO25LiamQvUzUg0vHahHkvnhazTJ92sjEivtkpO1mc377kFDwDiB6X8TUQUe+rCL4
 /xiigogY08hh7jXmFNWMUCjZ7VlfsVb/JkfTC+xx6W1lbam5squFJCdGceaNHf9NkWaRTKPMUYo
 ev7TAdn78vgVQo+2kWtA5MOlVsFi/tk5Mci9h54tcJWRrKt6ek9jWCSGn4Qm5b3Nk5+Ff2mOMvv
 rsyun3GQ==
X-Received: by 2002:a17:907:2da9:b0:c55:a4e6:a6 with SMTP id
 a640c23a62f3a-c59ea92f739mr392699866b.48.1798038033693; 
 Wed, 23 Dec 2026 07:00:33 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm328658266b.32.2026.12.23.07.00.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:00:33 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org (open list:Block layer core)
Subject: [PATCH v4 06/10] iotests: mark 149 as Linux-only
Date: Wed, 23 Dec 2026 15:57:37 +0100
Message-ID: <20261223145742.35177-7-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223145742.35177-1-bogorodskiy@gmail.com>
References: <20261223145742.35177-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ej1-x636.google.com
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

Test 149 requires Linux specific dm-crypt and cryptsetup,
so mark it supported only on Linux.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qemu-iotests/149 | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tests/qemu-iotests/149 b/tests/qemu-iotests/149
index 6dff39a28a..7b7afbd539 100755
--- a/tests/qemu-iotests/149
+++ b/tests/qemu-iotests/149
@@ -404,7 +404,8 @@ def test_once(config, qemu_img=False):
 
 
 # Obviously we only work with the luks image format
-iotests.script_initialize(supported_fmts=['luks'])
+iotests.script_initialize(supported_fmts=['luks'],
+                          supported_platforms=['linux'])
 
 # We need sudo in order to run cryptsetup to create
 # dm-crypt devices. This is safe to use on any
-- 
2.56.0


