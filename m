Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F1A606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RIiJyDbB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftxy-0007aW-D2; Tue, 22 Dec 2026 02:07:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftxJ-0007Bd-2J
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftxA-0001Np-EG
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797923191;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LUbxa6FoJTUWBHFZtlc4y8Qw64DyEH6RtD3JfB4a9do=;
 b=RIiJyDbB5AWdkGgcaw3gl9ukSl8CFH0GBG2XnTzUTShQKXwe1jiQvp7XMlmKNpDquMdwM3
 heQk+ysne5OpebqfRehTo3rOuo5rwdfRPczzd9rtQfLATDUE6h2HPrlojgXM3NeUODzeiU
 J1PxTJ0BDGvR2oJe8FHuMiI0puxV98c=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-533-LnF38f5rP224JG5w5IP_IQ-1; Tue,
 22 Dec 2026 07:06:27 +0000
X-MC-Unique: LnF38f5rP224JG5w5IP_IQ-1
X-Mimecast-MFC-AGG-ID: LnF38f5rP224JG5w5IP_IQ_1797923186
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 398DF1800495; Tue, 22 Dec 2026 07:06:26 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.2])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E849130002D3; Tue, 22 Dec 2026 07:06:25 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 6DC9B222B1CF; Tue, 22 Dec 2026 08:06:18 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, eblake@redhat.com, kwolf@redhat.com,
 lukasstraub2@web.de
Subject: [PATCH RFC 18/23] qemu-iotests/nbd-in-qcow2-chain: Wean off
 nbd-server-add
Date: Tue, 22 Dec 2026 08:06:13 +0100
Message-ID: <20261222070618.636228-19-armbru@redhat.com>
In-Reply-To: <20261222070618.636228-1-armbru@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=armbru@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QMP command nbd-server-add is deprecated.  Use block-export-add
instead.

Signed-off-by: Markus Armbruster <armbru@redhat.com>
---
 tests/qemu-iotests/tests/nbd-in-qcow2-chain     | 12 ++++++------
 tests/qemu-iotests/tests/nbd-in-qcow2-chain.out | 12 ++++++------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/tests/qemu-iotests/tests/nbd-in-qcow2-chain b/tests/qemu-iotests/tests/nbd-in-qcow2-chain
index 5c929e42f9e..8ecd8df4331 100755
--- a/tests/qemu-iotests/tests/nbd-in-qcow2-chain
+++ b/tests/qemu-iotests/tests/nbd-in-qcow2-chain
@@ -50,8 +50,8 @@ _send_qemu_cmd $QEMU_HANDLE '{"execute": "blockdev-add",
 _send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-start",
   "arguments": {"addr":{"type":"unix",
     "data":{"path":"'"$SOCK_DIR/nbd"'"}}}}' 'return'
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-add",
-  "arguments": {"device":"base","name":"base"}}' 'return'
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-add",
+  "arguments": {"type":"nbd","id":"base","node-name":"base"}}' 'return'
 
 echo
 echo "=== Adding explicit NBD client ==="
@@ -60,8 +60,8 @@ _send_qemu_cmd $QEMU_HANDLE '{"execute": "blockdev-add",
   "arguments": {"node-name":"client", "driver":"nbd",
      "read-only":true, "export":"base",
      "server":{"type":"unix", "path":"'"$SOCK_DIR/nbd"'"}}}' 'return'
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-add",
-  "arguments": {"device":"client","name":"client"}}' 'return'
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-add",
+  "arguments": {"type":"nbd","id":"client","node-name":"client"}}' 'return'
 
 echo
 echo "=== Creating wrapper image ==="
@@ -74,8 +74,8 @@ echo "=== Adding wrapper image with implicit client from qcow2 file ==="
 _send_qemu_cmd $QEMU_HANDLE '{"execute": "blockdev-add",
   "arguments": {"node-name":"wrap", "driver":"qcow2",
      "file":{"driver":"file", "filename":"'"$TEST_IMG"'"}}}' 'return'
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-add",
-  "arguments": {"device":"wrap","name":"wrap"}}' 'return'
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-add",
+  "arguments": {"type":"nbd","id":"wrap","node-name":"wrap"}}' 'return'
 
 echo
 echo "=== Checking NBD server ==="
diff --git a/tests/qemu-iotests/tests/nbd-in-qcow2-chain.out b/tests/qemu-iotests/tests/nbd-in-qcow2-chain.out
index b65cdaa4f25..d9c5a27ee3b 100644
--- a/tests/qemu-iotests/tests/nbd-in-qcow2-chain.out
+++ b/tests/qemu-iotests/tests/nbd-in-qcow2-chain.out
@@ -14,8 +14,8 @@ Formatting 'TEST_DIR/t.IMGFMT.base', fmt=IMGFMT size=104857600
   "arguments": {"addr":{"type":"unix",
     "data":{"path":"SOCK_DIR/nbd"}}}}
 {"return": {}}
-{"execute":"nbd-server-add",
-  "arguments": {"device":"base","name":"base"}}
+{"execute":"block-export-add",
+  "arguments": {"type":"nbd","id":"base","node-name":"base"}}
 {"return": {}}
 
 === Adding explicit NBD client ===
@@ -24,8 +24,8 @@ Formatting 'TEST_DIR/t.IMGFMT.base', fmt=IMGFMT size=104857600
      "read-only":true, "export":"base",
      "server":{"type":"unix", "path":"SOCK_DIR/nbd"}}}
 {"return": {}}
-{"execute":"nbd-server-add",
-  "arguments": {"device":"client","name":"client"}}
+{"execute":"block-export-add",
+  "arguments": {"type":"nbd","id":"client","node-name":"client"}}
 {"return": {}}
 
 === Creating wrapper image ===
@@ -36,8 +36,8 @@ Formatting 'TEST_DIR/t.IMGFMT', fmt=IMGFMT size=104857600 backing_file=nbd+unix:
   "arguments": {"node-name":"wrap", "driver":"IMGFMT",
      "file":{"driver":"file", "filename":"TEST_DIR/t.IMGFMT"}}}
 {"return": {}}
-{"execute":"nbd-server-add",
-  "arguments": {"device":"wrap","name":"wrap"}}
+{"execute":"block-export-add",
+  "arguments": {"type":"nbd","id":"wrap","node-name":"wrap"}}
 {"return": {}}
 
 === Checking NBD server ===
-- 
2.56.1


