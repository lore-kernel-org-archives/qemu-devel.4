Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A66B606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klRB+XPT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNq1-0005w6-UJ; Wed, 23 Dec 2026 10:01:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpb-0005ry-DE
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:44 -0500
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpX-0004LA-9h
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:43 -0500
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6b47c1a3c74so2281226a12.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798038037; x=1798642837; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=38dWrsSr7dq7CGW7X5t+PZK65OCbdGdS+3mjFfeGmUY=;
 b=klRB+XPTJEkZGIwoGLXkJZkVXfqBetRigybq1csct6bTKCJDy6j1jGIVeNrMK65yHL
 lYSjZbu9w23+IfxgvlKJicCDoY23GVPjdF2M5BNDA9hDg2KJrCI5QlkewtO9vpkMOD/7
 sKXrTK90+xFSIhMVQe29Q5SuUg5Wo+xvumQkKwizTTZKACfoI3JigBQNm7hTAkD+H/tg
 wZR/Wf35jXnbjLcTx6KU6FQvvYNKflusQLUSbMxfQSYEHetlWW8THZ0Bvluk1qorJwMc
 m/edVPyTVhcCNU2XNUG1FmaT+D9i5jJR5LSn+FPGCNoPiMXkjnnVeJMtYzpswehGJVO5
 EmwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038037; x=1798642837;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=38dWrsSr7dq7CGW7X5t+PZK65OCbdGdS+3mjFfeGmUY=;
 b=aD6gvfTydg1CUnQXQ7KnBnJG68D6YwnmZtPfIKNSfVxqozxZi0mvlnWN5iUQ9PLrUU
 M8LT9TCFmn8WCpKOLLJ5SvGRVRoC/AvuPNTdvyxiE7MkPxxMALe3Rp3FeDUwo58uhecj
 f48rrc/ibC4D5OfEa/OYw2CvZ2BOcxPCW2TQj9a6AJeGvpwctd9JyK0NRgRQkFwoe6Ly
 ELWPAfd/DD5gVpsMo/S69F8e3FSO1A77lTG2KNNBgUpKN3c6i6djs1sPqMkGSs0pO4EW
 vfhg+etZLVoTY/H6F7V3PL+lzkNSW88ME6iNScxh9NSgl0g7MiQVWv8Zx1OozJcKPlmC
 22JA==
X-Gm-Message-State: AB4q+uHOQ5LWlNtFfTtuANgBPQBoeYAY2RJ9DJS6wkzAm0HM6HeBBq1w
 BRWJWkZfwfX5tLrOM6caDMJuYMHvCK+ULRWVrNttvhpshsJVuxoqRp45oH6C/bMpcwA=
X-Gm-Gg: AZFdTZdwIIuh4iXUi2bfZfzje1G5Q3qGdhsXrHeorHtKHRjZiavttER7UPjpI5nVjDw
 EW98rsZyCyeHLleTPtZ5mKgsdWylQeIAQU+KDa8iQDbIk3wzfganGUxkg//vxfaclimTz5RL5ac
 P2Zed5zODDVWKlghyLIlRaLLxZ9uVBvHgx9zNKvuQVIskrych8KstuaTX0rUxHoryidbV+Aic8D
 ZoP0HSZc6JUSrPEXocFBJ/DDX+kh0i2lS92K1UAWmISGv2/55SZhHxhBCkuKxj8X7Oe8MJTitdM
 7ZuZOepoy2+CiJEMUX+4pNuhbYZAfXXyCI6gX9ZYiV0XoBC4uel0EI/U0qTo1mzuIuzZ2WBtB19
 L/W+hpYz7a2lqxMlXs3p5Jie38cniiAhlHLHAe/ETEAkZ83wUc0BK1YySTJksXU2o9IVPcPFkSU
 KiS+zpKYhwinaHVa5jozRC2kwTqju9VNn5Th6nxmC6RtTashykzTBQ6n5DBgo4qa99rNtd4JyHZ
 5MNYvM0zTLS1UBYAZxTkEedME+2pkf5YENjmHlQqYATsuZagi5mdvk4B5kD8QvN4S3Vj8VWsGCV
 IpFTEj0Om+EDFtDzzLqy8GdGcxhthMfNAfS75DIrFXxKzmaoiur43Sd6Qq49829m+b1qevt3TZI
 H/BreSk5fQy2deKroODJpT3U+VKtHE841vfFMiCaitkbFSuk4WU1coOwN8D6K
X-Received: by 2002:a17:907:9281:b0:c56:beaf:13d3 with SMTP id
 a640c23a62f3a-c59ea819959mr423035066b.22.1798038036952; 
 Wed, 23 Dec 2026 07:00:36 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm328658266b.32.2026.12.23.07.00.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:00:36 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org (open list:Block layer core)
Subject: [PATCH v4 10/10] iotests: fix test 211
Date: Wed, 23 Dec 2026 15:57:41 +0100
Message-ID: <20261223145742.35177-11-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223145742.35177-1-bogorodskiy@gmail.com>
References: <20261223145742.35177-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ed1-x533.google.com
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

Test 211 compares "qemu-img map" output against a fixed expected layout.
As this layout depends on the host filesystem, the test might fail.

Move away from direct output comparison and ensure correctness by
asserting the essential fields.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qemu-iotests/211     | 19 ++++++++++++++++++-
 tests/qemu-iotests/211.out |  1 -
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/tests/qemu-iotests/211 b/tests/qemu-iotests/211
index 1a3b4596c8..0b1fa7b33d 100755
--- a/tests/qemu-iotests/211
+++ b/tests/qemu-iotests/211
@@ -107,7 +107,24 @@ with iotests.FilePath('t.vdi') as disk_path, \
     vm.shutdown()
 
     iotests.img_info_log(disk_path)
-    iotests.log(iotests.qemu_img_map(disk_path))
+    img_map = iotests.qemu_img_map(disk_path)
+
+    assert len(img_map) > 0
+    assert img_map[0]['start'] == 0
+    mapping_offset = img_map[0]['offset'] - img_map[0]['start']
+    for i, ext in enumerate(img_map):
+        assert ext['length'] > 0
+        assert ext['compressed'] is False
+        assert ext['present'] is True
+        assert ext['data'] is True
+        assert ext['depth'] == 0
+        assert 'offset' in ext
+        if i != 0:
+            assert ext['offset'] - ext['start'] == mapping_offset
+            assert img_map[i - 1]['start'] + img_map[i - 1]['length'] == \
+                    ext['start']
+
+    assert img_map[-1]['start'] + img_map[-1]['length'] == size
 
     #
     # Invalid BlockdevRef
diff --git a/tests/qemu-iotests/211.out b/tests/qemu-iotests/211.out
index ff9f9a6913..caf5caae5e 100644
--- a/tests/qemu-iotests/211.out
+++ b/tests/qemu-iotests/211.out
@@ -53,7 +53,6 @@ file format: IMGFMT
 virtual size: 32 MiB (33554432 bytes)
 cluster_size: 1048576
 
-[{"compressed": false, "data": true, "depth": 0, "length": 3072, "offset": 1024, "present": true, "start": 0, "zero": false}, {"compressed": false, "data": true, "depth": 0, "length": 33551360, "offset": 4096, "present": true, "start": 3072, "zero": true}]
 === Invalid BlockdevRef ===
 
 {"execute": "blockdev-create", "arguments": {"job-id": "job0", "options": {"driver": "vdi", "file": "this doesn't exist", "size": 33554432}}}
-- 
2.56.0


