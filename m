Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A16606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rsEIJdHS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNq0-0005vz-GE; Wed, 23 Dec 2026 10:01:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpb-0005rp-2q
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:43 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpV-0004Kq-ME
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:41 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c59a3761303so313273766b.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798038036; x=1798642836; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=K7vP6aq5S1QHw3j0QGlVlTkM+O+AFJvge5FV5v2pL/8=;
 b=rsEIJdHS/kW5HfScKGYF6VtwFFpF9p2MpdUKZ5BC0SFsTNlCNXo/gVelcI0HF1pZPx
 dW5XrOQTVnWIOStEAeR5c9XZ8xKFbg3voiU0OukOgzGOBJdk4mQxBFmkK3HcBJOYHi7j
 skaaWUzhCF/VcoC+jAkG4v74xVOeubI7jmhMt6dQXc+lP5zSLfrB37YTKxE/FMe2HXUZ
 nlLJj7gc9aiU56FOqtc4mx0TL6bPqbgXcY45RM14vUtkQxWex1PBfZevSq2BFgLkarY3
 qcA8IvqmwNKAfNLZvrDzVpLL3yJWVGIiwmdixG9PSUjXLtOYhnAhdMXAbKH9L+8y3PFQ
 taIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038036; x=1798642836;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K7vP6aq5S1QHw3j0QGlVlTkM+O+AFJvge5FV5v2pL/8=;
 b=fw/j4aeT7/q7nR2N8kJprz3bzo9m5e5L8R8lGNHPoUvEfKIi3or24u6qzF9/17qgPi
 ql49UXo2OW08ilQHBGkpOGUcWgKiCtX5yqOFyX0bT26GbZjiNNmRgVJ5eW826hNkSdXe
 Grxc0N+jb22JgrfRz2YmzMveiV6iv9L9E497ITjrpZX14ni53XcB6BhQAXw9nJWQ4nyU
 Su2Rt+/yCxoZYDiQTx7cmAs8B5RjTKq7Ix7JLZl1ZqZ1OTTpj+i3tmbjMSxOEv6WbS5z
 GgkZZbKBU4C6qSI/tv657HWfn6rG5HaBljuvoz01T91PGssat7eJwpSRPM7VkdhhBRiZ
 SJkg==
X-Gm-Message-State: AB4q+uH/J49sdl6yiDH+uqsXq2vAKPtA+f6kCm+dJYtET0XIToTydzsB
 +mHVE6pLSeusRA4sZCAcqaXx9u7URECvuPHMnNbbqBDNEo6atY4zCjrVKRwRs27ti2Q=
X-Gm-Gg: AZFdTZfmOJHlWGe+3JT9xAOP/PBnhxR+VMkR5QjaO422FhAuUEP+K7BIkahQ0+qBIFi
 dUAoexHUjE87/0VFAk3Oyt9/qA6JIQXOLCHAs3vjjy38MdfNw+3/ndbEsy/RW1KsUB6JyiKJrPb
 iFsvDZY4bGOLHeg4toY8HCg4M83VQfh9Bvg05+v7hww9GbLtfNiIx7essrbkqmX90PFmDMrUOKB
 zgeXD36biDYPJ5+ELXGDkMytyENEPB3+MUgGx72FshqT0FFT1x6kSdgI6PI44MpXEHRVCycBbbE
 ekz5uBhPwkhKpezkSyQHK4TKg8DJ2HaPYv3zILCkAHYLDr8zxelRjikwOyejIVhGXMMkaSoBT6j
 xkOyQLMyL4/tw430N48k0rBoRLJlNtvlqulcYiBlTOcw9xUKTyux7LMzCh3llRcltbQ2If6YLXP
 lt0scPGLeYGa9jt4J9N/dXZLOU+BtMKN7VAsC8+tGBlRsaJEQqOM2+py2q4AJ6MREayOeVbbKJc
 RDmuv7Es8iLM1kslIW32RGFptL+/cQknzDpEkAWvWOqEjJLfcR6lXa6rQTB2INCt86Ay+/ixOr6
 3XsxZknqwUJEuNMKvHI6sTc2gj89dpXFZfEvrgHxzxiaZt7MTYMiRvFvjWE35vALeXQgjd5sM4E
 c93qy/d/BqrIVwYWXi1n+vipqp2dR+E1pTX/T8jXRsYRgwP27dEfOTTMy44DoM48zDnBGhjTAbt
 /y2tVyEw==
X-Received: by 2002:a17:907:9605:b0:c56:9482:717a with SMTP id
 a640c23a62f3a-c59ea82d401mr374738066b.40.1798038036014; 
 Wed, 23 Dec 2026 07:00:36 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm328658266b.32.2026.12.23.07.00.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:00:35 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org (open list:Block layer core)
Subject: [PATCH v4 09/10] iotests: properly skip tests that require OFD
 locking support
Date: Wed, 23 Dec 2026 15:57:40 +0100
Message-ID: <20261223145742.35177-10-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223145742.35177-1-bogorodskiy@gmail.com>
References: <20261223145742.35177-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ej1-x632.google.com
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

Tests 296, qemu-iotests/tests/migration-permissions, and
tests/mirror-top-perms require OFD locking support and fail when
it's not available.

Add the supports_ofd_lock() and verify_ofd_lock() helpers and
use them to skip these tests when necessary.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qemu-iotests/296                         |  1 +
 tests/qemu-iotests/iotests.py                  | 16 ++++++++++++++++
 tests/qemu-iotests/tests/migration-permissions |  3 +++
 tests/qemu-iotests/tests/mirror-top-perms      |  3 +++
 4 files changed, 23 insertions(+)

diff --git a/tests/qemu-iotests/296 b/tests/qemu-iotests/296
index 2b63cefff0..84fb8d0d9b 100755
--- a/tests/qemu-iotests/296
+++ b/tests/qemu-iotests/296
@@ -273,6 +273,7 @@ class EncryptionSetupTestCase(iotests.QMPTestCase):
 
 
 if __name__ == '__main__':
+    iotests.verify_ofd_lock()
     # support only raw luks since luks encrypted qcow2 is a proper
     # format driver which doesn't allow any sharing
     iotests.activate_logging()
diff --git a/tests/qemu-iotests/iotests.py b/tests/qemu-iotests/iotests.py
index 7017d2016c..90f25272d4 100644
--- a/tests/qemu-iotests/iotests.py
+++ b/tests/qemu-iotests/iotests.py
@@ -1588,6 +1588,22 @@ def verify_qcow2_zstd_compression():
     if not supports_qcow2_zstd_compression():
         notrun('zstd compression not supported')
 
+def supports_ofd_lock() -> bool:
+    with FilePath('ofdlock.raw') as img_file:
+        qemu_img_create('-f', 'raw', img_file, '1M')
+        res = qemu_img('info', '--image-opts',
+                       f'driver=file,locking=on,filename={img_file}',
+                       check=False)
+        res.check_returncode()
+        if "falling back to POSIX file" in res.stdout:
+            return False
+        else:
+            return True
+
+def verify_ofd_lock():
+    if not supports_ofd_lock():
+        notrun('OFD locking is unavailable')
+
 def qemu_pipe(*args: str) -> str:
     """
     Run qemu with an option to print something and exit (e.g. a help option).
diff --git a/tests/qemu-iotests/tests/migration-permissions b/tests/qemu-iotests/tests/migration-permissions
index 0deaad2d3a..7f943113e9 100755
--- a/tests/qemu-iotests/tests/migration-permissions
+++ b/tests/qemu-iotests/tests/migration-permissions
@@ -30,6 +30,9 @@ mig_sock = os.path.join(iotests.sock_dir, 'mig.sock')
 
 class TestMigrationPermissions(iotests.QMPTestCase):
     def setUp(self):
+        if not iotests.supports_ofd_lock():
+            self.case_skip("OFD locking is unavailable")
+
         qemu_img_create('-f', imgfmt, test_img, '1M')
 
         # Set up two VMs (source and destination) accessing the same raw
diff --git a/tests/qemu-iotests/tests/mirror-top-perms b/tests/qemu-iotests/tests/mirror-top-perms
index fab9907e92..653f2e4a6d 100755
--- a/tests/qemu-iotests/tests/mirror-top-perms
+++ b/tests/qemu-iotests/tests/mirror-top-perms
@@ -33,6 +33,9 @@ source = os.path.join(iotests.test_dir, 'source.img')
 
 class TestMirrorTopPerms(iotests.QMPTestCase):
     def setUp(self):
+        if not iotests.supports_ofd_lock():
+            self.case_skip("OFD locking is unavailable")
+
         qemu_img('create', '-f', iotests.imgfmt, source, str(image_size))
         self.vm = iotests.VM()
         self.vm.add_drive(source)
-- 
2.56.0


