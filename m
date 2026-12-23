Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECD4606A334
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGnt8BdP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNqj-00063k-9o; Wed, 23 Dec 2026 10:01:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpc-0005s7-PY
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:45 -0500
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpV-0004Kj-Ge
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:44 -0500
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c59f8a10782so148547766b.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798038035; x=1798642835; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=35g4FLKL6yEA8ziN66v1CUgLUxjBA1s6MbjCUNl4ucs=;
 b=uGnt8BdPoCZLyOeN9ThvKxf6t1fjFxMs/V+JnXUG+ED1fvu+SJ3FpuIUlovaNSdkmz
 uzzeaN1TM4CoriZ/N7Fk1POmZ2zELCUamCFmq/jTx5svkqygsieGOdT3NibfTv6GmXF+
 tSbvSHTOeqnCkPTtQgWxKqiVmDCLvtt7J+Q6RGug3xb9QBCyTSqDN9mOrTF2rHEuohBm
 fIGyAHf6ltb7R8zyoC1pVo50S6llSAQFrVAXeA2yXAz0b+0LzpZnMqHUhXLCS2dhQGoE
 WyvHe/v2aDL9mzwhJXS5prD/MPi6US5KWwmVEyUXOQsbS7CxJHbqASPrO7iTUZz9PrGO
 LNFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038035; x=1798642835;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=35g4FLKL6yEA8ziN66v1CUgLUxjBA1s6MbjCUNl4ucs=;
 b=SN0T7QT5oPIoS1Po45i6JZ2qlMDtQh1xX2FfhnHVc9isBbJq1rCEat1w7H8WYiezpg
 KXr6Um10YSZKkm9sE82vuVnjPNvyoxnS4skUbsnY7nUS8sE0qXMPzisx/2mMjmPuqm4Y
 rcbwULlRYhOLHvjUMsSx4hnljr+PjLGBSFd0e6N4PMKXHMfn7dbluxnFwIyYb2o+WLgr
 XJJpJeKJxHk9PS9a02LZ1NxI9gLi7wxQuEz8WO1Xir9tw6f/1ktknFyjpubIiDFMpa6M
 ygKuzHZuCrnK4Zo+hyCXAdzU1rDzED4Ug9DIb5+UjO63Ek5j/yqbQmtsv8NWZrJd75m/
 tVuA==
X-Gm-Message-State: AB4q+uGB45F/dGqBfr9B6L5d56IEx1iGeb7BzVA+V/lzSGRzyVkxWvEa
 MTr0aGmBw0P+DQcXKOUZHY8m1+w1lrBpQvxygyp8vGi00LW2qgB3I0gFbPFO2QgSvkI=
X-Gm-Gg: AZFdTZdDmvAnbF51D1B91UH7YD9yqQIStFUi4nMmPJa5uLXuaGkLF04Fehd44TEhAdR
 l7hclV9JrftIXw5Nd9f8YIY0lbHZl1QhIsfoaZE8GSoDCJbkCq24hH4wDgLfDLq52L/cRo8xglu
 Aef6SrLO8mDzaOx9gBUCoyJpct0oc+QZ4fS4zRfGkpQQEr2G5ccueDxtRTOlUbE8wDKrH29E/x7
 ureLavQA3APZGoix840UT3Sx245POur8adx/CdPU9Ax7P93Nspd9fmPGx69DSOQ4eHQSVO9leFq
 439/OPSpTGZ45lOAYTZewkD73PcPxYDxktM++80fHxTmT6ndG7nOZf30vq7cywc1hq9y9vEMMGv
 BT/AS1wQXJ8v/feShwO5expIE8gamO8dj2wALF5cZ8yx76hpUkWWANwmCGwjOMKiQvUobfXTKdV
 wFNyCI5/aXnRrV48oTY5WK7bq6TmIg97XNEMcLCYLJxvONstI9FJhHsp9tEV7lZFEEllQYNnTI3
 Rz6qV8dzMIZ9zLHxadKDQ4kmNfVDTBurGcm2yklaIOO17K03msPOvYzY3sXcfKHSkjWvolqCjEj
 PTCNmurXv/5pRDqwqZL2l4m9IyvBXnLxnneP2sBf7Q8sWV0wQCUnxBk5oT4bz/oFbrn+VdnRMtc
 1bU0sti5iqEKw1vXOmHpepX47ptDnXjFwm1vO5LNi8/UW2bLhRWKG64fc4G5d
X-Received: by 2002:a17:907:a287:b0:c55:410f:73a1 with SMTP id
 a640c23a62f3a-c59ea7bfd12mr401591866b.14.1798038035338; 
 Wed, 23 Dec 2026 07:00:35 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm328658266b.32.2026.12.23.07.00.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:00:35 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org (open list:Block layer core)
Subject: [PATCH v4 08/10] iotests: fix possible race in 145
Date: Wed, 23 Dec 2026 15:57:39 +0100
Message-ID: <20261223145742.35177-9-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223145742.35177-1-bogorodskiy@gmail.com>
References: <20261223145742.35177-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ej1-x629.google.com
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

Test 145 uses "-incoming 'exec:true'" argument for QEMU.
It is possible that it reads the migration input before
processing "quit", so it'll report an error and the test
will fail.

Fix by using a migration socket, similarly to how test 181
already does that.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qemu-iotests/145 | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tests/qemu-iotests/145 b/tests/qemu-iotests/145
index bbc3c34c19..3711250c7d 100755
--- a/tests/qemu-iotests/145
+++ b/tests/qemu-iotests/145
@@ -25,8 +25,11 @@ echo "QA output created by $seq"
 
 status=1	# failure is the default!
 
+MIG_SOCKET="${SOCK_DIR}/migrate"
+
 _cleanup()
 {
+	rm -f "${MIG_SOCKET}"
 	_cleanup_test_img
 	true
 }
@@ -56,7 +59,7 @@ else
 fi
 
 echo quit | $QEMU -nographic $SYSEMU_EXTRA_ARGS -drive $SYSEMU_DRIVE_ARG \
-                  -incoming 'exec:true' -snapshot -serial none -monitor stdio \
+                  -incoming "unix:${MIG_SOCKET}" -snapshot -serial none -monitor stdio \
           | _filter_qemu | _filter_hmp
 
 # success, all done
-- 
2.56.0


