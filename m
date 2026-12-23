Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B421606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPJHnvmQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNpg-0005tb-7P; Wed, 23 Dec 2026 10:00:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpZ-0005r3-EM
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:41 -0500
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpT-0004K3-Rr
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:39 -0500
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c598f0c533fso282114066b.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798038033; x=1798642833; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4bwALAOugqP+6U/jBDmD5iA4eEaAn9l9Xu/KF4OZNqE=;
 b=RPJHnvmQbMgDYeNHHej+w8vhEiz1V5zisHDMNmVp/0u9WYoy0tXJHTlYJproJy1xnk
 NnfO5F3bdi+aef+rwttSXGV1Zogsf29J4g2+xgknoT6ntr40C07ovSV1iXqH8ijdk1Qd
 ziNlV1QIC4JUoX65YXObo7r9K5KuaWp+mL+bmJl24uCOrViaJ7hSYwXjycQZLKlGba7K
 PfS/cEVAnDw9O+oYbgP1L/BMFJ3ZPwiBdBOfABhSu+PyxU7BbS9tFbTnSHvp1XQbHc3S
 LRYBxE6zYhqVPPbupoO9eCzcwOErsF5CPd31jl1ML4oGF2B+u+Yo3j1hlPUMfxWlPjSo
 qM4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038033; x=1798642833;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4bwALAOugqP+6U/jBDmD5iA4eEaAn9l9Xu/KF4OZNqE=;
 b=Nc9JVIihS/jAefKpyITXhT7VWu49cKd32dJ5eYUs9WBD1zWrcsED2U4p+owK96zhFA
 JzlelDRzEvkIAzh84fDmbO01otDJovc4t+hDnLhckKQU4mlBpZj2bjehS16UirLFl0jd
 F/oU+LhjTmRm1EGK+6IGhZNd5txuqynxegCjEcOc4PmPlCNzV6UW9/Aarh2mlurAODBa
 r6pdhlj0X6QB3gHW98VKFexhiPL22MswDZV0ieiyG8eJC8efF2l8xpUR3eeXatqXgymQ
 t8TDhe7s4z4ZPjssMER0ElvdN3WohMfPUodn8EPjm9WdMC+bczKHgdVN7LE1Ig1s2eNJ
 fFbg==
X-Gm-Message-State: AB4q+uHbQE0KlrGHK1KTNNUOzTW3rbqOIqGMfBWnNBLzLeND4ZEhkzgY
 3DQ5uVFgtW6iDv1hQbC/PCTeecjwbaeZ4a3l/WLEYA0M0oaGdOvUtWZs3sPIIB0OpAE=
X-Gm-Gg: AZFdTZdPMCzULQ/ywOC/OpbyKPpuzjbEVnl8ul37OwTlZw3N4H4iOuaptVJ2fhYW3+J
 OqnIhOVnqgCgMdgy3PSdo/Hlv+hYSka2dGD5B1RjzbLWyPmazslALsLcK3dBwR2SMYqml9CvcMZ
 OEodktldrz5qz33onlinbCcBdXtIKpxhKcpdAkPa7r75Hb6S7tkM/JQkJh0biSkRMPNleziRz6k
 P0/oGJFwpZPfi2LJ4zFKnp9peARZiLiaAB4IbrNd24Ged2I3BOIflDEmjtGvO9ORF9SWwIIjirs
 WwS0KD8zef7oaARaUIwS1VFZKkWFLp13JKHI1XI30wo0w6t0kdA5paKkchOej66gj+ceyFPGaWE
 R7kcyDFSuxQ397tGQmTMWyXgRxUi6rmjkRR3iIXdyJISUMaJuh+meNoF6qZBJVuMJMmu8Ag1UCs
 IOu/e9uCKBiVOBYLKX2OSOfY2YRyiqgBWF2FMdswbAiVe9r3jJBdie6C1G7Jxp050JwGDdRWDRk
 +bbmoezdJnZggFT8s1SFJeLHcFzBJywTp9q2BTEDGTvwz6xw0sQaQxDIY7kSIuGzMHHw9ykOWpn
 JWnUzb+XRlsuVcF6IZ4BMv6OINqOEqzl94jO9PCxhAsVSXPAU4uIUULdPwyNmLv+/wuHahjcu58
 Pg4tS5k1SBLfZjhi4/w2FO3U+BqFFjgpjlnAimy0w/KS8CU/wElSGbk4KR4kBVw==
X-Received: by 2002:a17:906:7305:b0:c50:6505:624 with SMTP id
 a640c23a62f3a-c59ea93c0cfmr450659566b.43.1798038033032; 
 Wed, 23 Dec 2026 07:00:33 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm328658266b.32.2026.12.23.07.00.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:00:32 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org (open list:Block layer core)
Subject: [PATCH v4 05/10] iotests: skip preallocation tests if not supported
Date: Wed, 23 Dec 2026 15:57:36 +0100
Message-ID: <20261223145742.35177-6-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223145742.35177-1-bogorodskiy@gmail.com>
References: <20261223145742.35177-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ej1-x62e.google.com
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

Skip preallocation tests requiring efficient zero writes if
not supported. Support is detected by probing
"qemu-io write -z -n".

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qemu-iotests/298 | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tests/qemu-iotests/298 b/tests/qemu-iotests/298
index f2b94077f4..869bdb3242 100755
--- a/tests/qemu-iotests/298
+++ b/tests/qemu-iotests/298
@@ -18,6 +18,7 @@
 # along with this program.  If not, see <http://www.gnu.org/licenses/>.
 #
 
+import errno
 import os
 import iotests
 
@@ -32,6 +33,15 @@ drive_opts = f'node-name=disk,driver={iotests.imgfmt},' \
 
 class TestPreallocateBase(iotests.QMPTestCase):
     def setUp(self):
+        with iotests.FilePath('zero-probe.raw') as probe_path:
+            iotests.qemu_img_create('-f', 'raw', probe_path, '1M')
+            ret = iotests.qemu_io('-f', 'raw', '-c', 'write -z -n -q 0 1M',
+                                  probe_path, check=False)
+            if ret.returncode != 0:
+                if os.strerror(errno.ENOTSUP) in ret.stdout:
+                    self.case_skip("File backend does not support "
+                                   "efficient zero writes")
+            self.assertEqual(ret.returncode, 0, ret.stdout)
         iotests.qemu_img_create('-f', iotests.imgfmt, disk, str(10 * MiB))
 
     def tearDown(self):
-- 
2.56.0


