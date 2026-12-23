Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A8F606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBfeMApX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNqj-0006G2-Oi; Wed, 23 Dec 2026 10:01:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpc-0005s8-Q8
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:45 -0500
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpV-0004KR-Ff
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:44 -0500
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c530a7692bcso235114766b.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798038035; x=1798642835; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=N1raYvW42fU/LSZXOaaMN/iVhIg0ODAhlaRD6Vlq2Bw=;
 b=iBfeMApXuE0VnJpan5SlGJSdSCBUg7X0oCeU3MN1Th7teKdBh0veZBwaBbwaRJAhKz
 OYjHEQUlMwmlTIkrtbJeqte3r8XwrfBrSXVLeKxHqUSJ6H2ed8MWooDCXttoJLT6ZN+x
 ImuCyJCeHKbKSsX2lE0/uYJ0pulf5HA+ArSIOPGeq/mJrVvntlBnHxkPmezO9NNb1p01
 3ltOwBQb8QaHYR4bxDNEwvqSNXr4zNB1ncSLmHcYOySerNr3PmW/vDgk8LAMTB3GRqsf
 roNZlN/GDUUylrwnqJwNygvIb79JsTOH2zwFUDDQPC6FMo/saQpOI+ko84ILh7m69/Ql
 aB2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038035; x=1798642835;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=N1raYvW42fU/LSZXOaaMN/iVhIg0ODAhlaRD6Vlq2Bw=;
 b=rEw7oPeKHSgEFQFOBO8htsfn1degIeBEMpNEU3i2reMSIkrcBj+IDtsqKRD3dGD05b
 E9qDm6abnhQv2e+PSUjrqEtYfhFgVXU/DQ/AyXNvdjMqe3gc94csbnG2E+1sH5QAA+jT
 1iN5UcTvmlmmAVUNmFnrPtxfEF1OXSQNxf1V8Tc5d/ns9ThPJsQIvYGTKTXnp1N/m5XX
 Z7Qp6x4fRhpnsktcTIuqDWoyRkLnU0RBHVbuDn3nbhp/7G9L/YOhJLG5w2+jr3RctfIa
 8dC5fs2GIP1y4TWw9UO44TepOrhfJCStJjhsX+y5RVYqFZKTEyIWBcY3X1o7Kyx9sCJi
 OMPw==
X-Gm-Message-State: AB4q+uGRDs86ZOoQsQm8wvYKOLpnaZPe2GHIK5biqfjn2AI+q2SLLXoO
 oStZ4Thw7sg2q/7D7qTPvVAgNxOanwrMD+UYcQMnhDIyemXhZfa3/YB/4Nd4i+mXf9E=
X-Gm-Gg: AZFdTZe58gSmG+mWnOVAw8Asqco30OpPpxvfZgwlGgvoPruR5Hx4eFTJtfpB7TA36xj
 6rsFm3H+nrUPQDwRcHJyzKpt08l65fj7MEuMNYNbMY85uzwrJArIu5mtt+StYTywUkHE0VV/efd
 3CrFVssIEmDTvn2exVIGQxgNWwgFrTMfZLu1ucai7Sq5KLuRZamzujHydIWJVUnrUQhbwokl8gL
 OZ6alY9EHKw+8zR7e9F8fplQtUmqH84yGG5mndJcmcEMauF4IMBcELDWnuYQuzE1zXu2YvK9N2D
 H1x+pqu3aPnsL0tD6wucazvly2876PFzOD5IJCqtTX5sROQb0wjUFCw7bUGRhfEhC5vZZdQ+o8C
 zSa9sjUZ5d7UFLcyD+lNKm0AaoTuAoAW2TYj/F1cPo2MwlJBCavR5pDmsExDubhYSKC0grFzi6j
 i4kX6pa87O7ebX9OMdOyFLRPhlVbGPbkQsTDoeI8uX6lWsOqcHb7BXEL+zHk7M9aB9cdY9DVaCu
 3Bk3FqtN5GwntpDVtiAhzRg0fPnKbuO9qCKFUgOCkaeXg1QcrDJ8FAfLMct6orzp65bZL+10EN7
 GNhbH5Kolkn4Csgi/amV6LJ17JFMDzzIHqlNWRJuRtRmUW7unwbyuzI2PnqPSHa9JzBEjELymiS
 f46og3eYskxzVhSsg9M5gtG0E3U2FmJx5wOwweID0KBiNz8LYruu82gKi9YZCsZKpMskrmHUuuh
 7Hl0Hhzg==
X-Received: by 2002:a17:907:968f:b0:c50:c04d:cbb3 with SMTP id
 a640c23a62f3a-c59ea4d03damr393345566b.0.1798038034609; 
 Wed, 23 Dec 2026 07:00:34 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm328658266b.32.2026.12.23.07.00.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:00:34 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org (open list:Block layer core)
Subject: [PATCH v4 07/10] iotests: fix test 162
Date: Wed, 23 Dec 2026 15:57:38 +0100
Message-ID: <20261223145742.35177-8-bogorodskiy@gmail.com>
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

Test 162 expects Linux error messages. These messages could
be different on other OSes, on FreeBSD for example.
Add a _normalize_errors() helper to cut these
OS specific strerror() messages.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qemu-iotests/162     | 15 ++++++++++++---
 tests/qemu-iotests/162.out |  6 +++---
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/tests/qemu-iotests/162 b/tests/qemu-iotests/162
index 4f01611886..a8aa61a837 100755
--- a/tests/qemu-iotests/162
+++ b/tests/qemu-iotests/162
@@ -33,6 +33,13 @@ _cleanup()
 }
 trap "_cleanup; exit \$status" 0 1 2 3 15
 
+_normalize_errors()
+{
+    # chop off strerror() strings as they are different across OSes
+    sed -e "s/\(address resolution failed for -1:10809\).*/\1/" \
+        -e "s/\(Failed to connect to 'localhost:0'\).*/\1/"
+}
+
 # get standard environment, filters and checks
 . ./common.rc
 . ./common.filter
@@ -45,7 +52,7 @@ echo '=== NBD ==='
 # NBD expects all of its arguments to be strings
 
 # So this should not crash
-$QEMU_IMG info 'json:{"driver": "nbd", "host": -1}'
+$QEMU_IMG info 'json:{"driver": "nbd", "host": -1}' 2>&1 | _normalize_errors
 
 # And this should not treat @port as if it had not been specified
 # (We need to set up a server here, because the error message for "Connection
@@ -78,10 +85,12 @@ echo '=== SSH ==='
 # expected to be an integer
 
 # So "0" should be converted to an integer here (instead of crashing)
-$QEMU_IMG info 'json:{"driver": "ssh", "host": "localhost", "port": "0", "path": "/foo"}'
+$QEMU_IMG info \
+    'json:{"driver": "ssh", "host": "localhost", "port": "0", "path": "/foo"}' 2>&1 | \
+        _normalize_errors
 # The same, basically (all values for --image-opts are seen as strings in qemu)
 $QEMU_IMG info --image-opts \
-    driver=ssh,host=localhost,port=0,path=/foo
+    driver=ssh,host=localhost,port=0,path=/foo 2>&1 | _normalize_errors
 
 # This, however, should fail because of the wrong type
 $QEMU_IMG info 'json:{"driver": "ssh", "host": "localhost", "port": 0.42, "path": "/foo"}'
diff --git a/tests/qemu-iotests/162.out b/tests/qemu-iotests/162.out
index f8714cb0d2..12e31e6136 100644
--- a/tests/qemu-iotests/162.out
+++ b/tests/qemu-iotests/162.out
@@ -1,13 +1,13 @@
 QA output created by 162
 
 === NBD ===
-qemu-img: Could not open 'json:{"driver": "nbd", "host": -1}': address resolution failed for -1:10809: Name or service not known
+qemu-img: Could not open 'json:{"driver": "nbd", "host": -1}': address resolution failed for -1:10809
 image: nbd://localhost:PORT
 image: nbd+unix://?socket=42
 
 === SSH ===
-qemu-img: Could not open 'json:{"driver": "ssh", "host": "localhost", "port": "0", "path": "/foo"}': Failed to connect to 'localhost:0': Connection refused
-qemu-img: Could not open 'driver=ssh,host=localhost,port=0,path=/foo': Failed to connect to 'localhost:0': Connection refused
+qemu-img: Could not open 'json:{"driver": "ssh", "host": "localhost", "port": "0", "path": "/foo"}': Failed to connect to 'localhost:0'
+qemu-img: Could not open 'driver=ssh,host=localhost,port=0,path=/foo': Failed to connect to 'localhost:0'
 qemu-img: Could not open 'json:{"driver": "ssh", "host": "localhost", "port": 0.42, "path": "/foo"}': Parameter 'port' expects a number
 qemu-img: Could not open 'driver=ssh,host=localhost,port=0.42,path=/foo': Parameter 'port' expects a number
 
-- 
2.56.0


