Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BDD606A334
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enP7FMlg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNqp-0006XB-Lq; Wed, 23 Dec 2026 10:01:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpX-0005pQ-Is
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:39 -0500
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpR-0004JT-Rj
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:38 -0500
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c5690bc00e9so324657866b.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798038031; x=1798642831; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=K23h2jXxQNyBg26vL0V/QpQIbXneGcdCJ0PaSeBHlrs=;
 b=enP7FMlg+8Mt3nflq6HVM/bZjLO65VG6fO26tirNQYpZj3ovSvtOXDc7j4mstCGjOd
 yoWoyhGQrHPzIoSZNw70Q/g8nU0bNp01Q22C5FMfkKKfhxEIXjwE1jSrK2PQHgJ0WrkK
 cZHI1EXdw/bl4288N4Hro5JP0IgmFIHoRX7mlNQ2aQqCXiAseiieU9n6TuqZKqk2Egn1
 4QtAn+shotMIGws12cXRWABndC5PhozWTzvZA3ToG1P0V2h7ohRWSelf0Q2hVgHsddGa
 HU0YroheSKfiHCcyu3fYIG/Vce/4Q66woX4Y6RQ7HDXE3DWNyB2kIXuXfu53SCnx4JoT
 nAow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038031; x=1798642831;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K23h2jXxQNyBg26vL0V/QpQIbXneGcdCJ0PaSeBHlrs=;
 b=YJmj8ftuFq+DwPu7uGbbHSbz0k5VtSwnd7EE5O0KCpssqpbRQ3t1poZr6xTzDh3QVs
 btquSdphukcSgCtz+dBU6xhcHBMyU9ZrY1mNGid7SHsXcsGNOzsG2W2ozpvYYHfcRP85
 DE8M7F9B+EyT4KQ2uYVaSvFIZ2ueee1I34cEfPeMAk4y/ILKVxzwXrJbBrbix93mhIph
 YamYpjKUKd1uGl58HO9F51+FCkG6DQd6CQX3wyCaTuQp5f7ZiBSE1Zj5g3FDKL4bkI0F
 e5W2NIQdPi4qwsa3NxONeD6dmSzXZg8dHe0sdb2p76x9n+y4DEEF46EciBkujAknURZ1
 FReA==
X-Gm-Message-State: AB4q+uHQWbWgpaTktz05NMTgSj8qSW+GEw9FP1IbRrNjQ7yppdskJz5Q
 sfZFL1wIzcNS7PV7y+NKPQr4e/rVEwvQpBbh7lhnhkmhWoV8YA9PUSuPhvr5jNCPx0Y=
X-Gm-Gg: AZFdTZdwH3quLG0WbdYErIez77R2fxrUIEs5F7PvCn0wKrmLhAyqtK17a/vSmlV1YVU
 k1NVL2KZktqKjraBPi8fKeCLgmjJ5KgGqZ1wUvx9GqkOZTRv8NWZYblHh38ll6OjCwQgyB7nfbg
 q6v/kmUJjNhnIWpypGdLrGWQM8L8A0V+zZknzvjds/5RfwjJNa7vcz4hMHb17XRuPPSI3Dq9wU6
 qb+pAZ4MVvW5wdXmcC23xbAdOry9SIsPsvm5cvDkGCkAeheqg6zdDS7ZI5M9WBaOPHXVRcVmzAI
 o5033VQoLUZpNDT8jFD5+qL3VknB8UuPCmqkbwhQ4WTTOEyOYw7tJN5+Y6eSzqmB7Xv34f9hiK0
 tvYw5VnBflwx7IKAp08DTRCA0X84wGw6MIbrFUIvQz3q8iQwmqHHpY7F7ZRhklfqzmAe2ZKBk7q
 iznKjx3Md7V9EGKd4EWvcH8qUtXnuHrqA9ux/HWVW2cnfAiCjIVG2P5Dbiglbg7NeyovqMkpQwZ
 EYeYrmhjUabKIWcSFfRSkkIQx2UgpjGF8/7iZEuCbFoGGYFY+D+3xakYrAOcFUfMDt8ElTBbzOs
 8Cawbjqj2n9phcdqlbylyDyh9XZYnI7EMUbrnofdkM6c52hTc9iXbqVU83VthBnqxuUPx3/+Y5I
 LfeCV0HNjQSi1pV1+kPnndQD5gkB28WAnEACRb6agCwQKaKi5mxUqzraqaldf
X-Received: by 2002:a17:907:e1cc:10b0:c59:eebb:e717 with SMTP id
 a640c23a62f3a-c59eebbe912mr252439766b.0.1798038030329; 
 Wed, 23 Dec 2026 07:00:30 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm328658266b.32.2026.12.23.07.00.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:00:29 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org (open list:Block layer core)
Subject: [PATCH v4 01/10] iotests: use gsed when necessary
Date: Wed, 23 Dec 2026 15:57:32 +0100
Message-ID: <20261223145742.35177-2-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223145742.35177-1-bogorodskiy@gmail.com>
References: <20261223145742.35177-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ej1-x635.google.com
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

Some iotests fail on FreeBSD because the tests call sed
directly, and BSD sed is not always compatible with GNU sed.
As common.rc already provides the gsed() wrapper, use it
instead if needed.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qemu-iotests/115           | 2 +-
 tests/qemu-iotests/common.filter | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/tests/qemu-iotests/115 b/tests/qemu-iotests/115
index 5c8a12f85a..e3ff91de7a 100755
--- a/tests/qemu-iotests/115
+++ b/tests/qemu-iotests/115
@@ -78,7 +78,7 @@ _make_test_img -o "refcount_bits=64,cluster_size=512,preallocation=metadata" 256
 # qemu-img check for that purpose, too.
 
 $QEMU_IMG check "$TEST_IMG" | \
-    sed -e 's/^.* = \([0-9]\+\.[0-9]\+% allocated\).*\(clusters\)$/\1 \2/' \
+    gsed -e 's/^.* = \([0-9]\+\.[0-9]\+% allocated\).*\(clusters\)$/\1 \2/' \
         -e '/^Image end offset/d'
 
 # (Note that we cannot use _check_test_img because that function filters out the
diff --git a/tests/qemu-iotests/common.filter b/tests/qemu-iotests/common.filter
index ce4213cb97..f7211a0a29 100644
--- a/tests/qemu-iotests/common.filter
+++ b/tests/qemu-iotests/common.filter
@@ -130,7 +130,7 @@ _filter_actual_image_size()
 # Filename filters for qemu-img create
 _filter_img_create_filenames()
 {
-    sed \
+    gsed \
         -e "s#$REMOTE_TEST_DIR#TEST_DIR#g" \
         -e "s#$IMGPROTO:$TEST_DIR#TEST_DIR#g" \
         -e "s#$TEST_DIR#TEST_DIR#g" \
@@ -296,7 +296,7 @@ _filter_qemu_img_map()
         data_file_filter=(-e "s#$data_file_pattern#\\1#")
     fi
 
-    sed -e 's/\([0-9a-fx]* *[0-9a-fx]* *\)[0-9a-fx]* */\1/g' \
+    gsed -e 's/\([0-9a-fx]* *[0-9a-fx]* *\)[0-9a-fx]* */\1/g' \
         -e 's/"offset": [0-9]\+/"offset": OFFSET/g' \
         -e 's/Mapped to *//' \
         "${data_file_filter[@]}" \
@@ -310,7 +310,7 @@ _filter_nbd()
     # receive callbacks sometimes, making them unreliable.
     #
     # Filter out the TCP port number since this changes between runs.
-    sed -e '/nbd\/.*\.c:/d' \
+    gsed -e '/nbd\/.*\.c:/d' \
         -e 's#127\.0\.0\.1:[0-9]*#127.0.0.1:PORT#g' \
         -e 's#localhost:[0-9]*#localhost:PORT#g' \
         -e 's#host=127\.0\.0\.1,port=[0-9]*#host=127.0.0.1,port=PORT#g' \
-- 
2.56.0


