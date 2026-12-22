Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1C3606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d/PPvE+g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftxo-0007R5-6K; Tue, 22 Dec 2026 02:07:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftxD-00074X-VU
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftx9-0001H1-HI
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797923189;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3ADDt3EZbtyqnAR+67G41OOY3pdx39krgwkdEpambtk=;
 b=d/PPvE+gOm0GerQTkJBl7XR7AugO99Vo2n3tIZJSCb+1wD3+CWf22/oS5YeuX0v4cLTEuO
 CytiZgFKwK2Ori6IxhsnBuxumVGOI1pb+7AUKzWOiTV2DSomrndHMxTNG3XTToj5bGOWRA
 apyhA5HVJCCF7p3r1HikF9nurVDgwUI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-578-51yTK_ulOzmrlPMNA5MLng-1; Tue,
 22 Dec 2026 07:06:25 +0000
X-MC-Unique: 51yTK_ulOzmrlPMNA5MLng-1
X-Mimecast-MFC-AGG-ID: 51yTK_ulOzmrlPMNA5MLng_1797923183
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C8CE4180047A; Tue, 22 Dec 2026 07:06:23 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.2])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5113530002D6; Tue, 22 Dec 2026 07:06:23 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 5C403222B1C9; Tue, 22 Dec 2026 08:06:18 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, eblake@redhat.com, kwolf@redhat.com,
 lukasstraub2@web.de
Subject: [PATCH RFC 12/23] qemu-iotests/223: Wean off nbd-server-add,
 nbd-server-remove
Date: Tue, 22 Dec 2026 08:06:07 +0100
Message-ID: <20261222070618.636228-13-armbru@redhat.com>
In-Reply-To: <20261222070618.636228-1-armbru@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=armbru@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

QMP commands nbd-server-add and nbd-server-remove are deprecated.  Use
block-export-add and block-export-del instead.

Signed-off-by: Markus Armbruster <armbru@redhat.com>
---
 tests/qemu-iotests/223     |  48 +++++++++---------
 tests/qemu-iotests/223.out | 100 +++++++++++++++++++------------------
 2 files changed, 77 insertions(+), 71 deletions(-)

diff --git a/tests/qemu-iotests/223 b/tests/qemu-iotests/223
index 0bbb2830107..8309cc9e209 100755
--- a/tests/qemu-iotests/223
+++ b/tests/qemu-iotests/223
@@ -136,8 +136,8 @@ _send_qemu_cmd $QEMU_HANDLE '{"execute":"x-blockdev-set-iothread",
   "arguments":{"node-name":"n", "iothread":"io0"}}' "return"
 fi
 
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-add",
-  "arguments":{"device":"n"}}' "error" # Attempt add without server
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n", "node-name":"n"}}' "error" # Attempt add without server
 _send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-start",
   "arguments":{"addr":{"type":"unix",
     "data":{"path":"'"$SOCK_DIR/nbd"'"}}}}' "return"
@@ -145,21 +145,23 @@ _send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-start",
   "arguments":{"addr":{"type":"unix",
     "data":{"path":"'"$SOCK_DIR/nbd"1'"}}}}' "error" # Attempt second server
 $QEMU_NBD_PROG -L -k "$SOCK_DIR/nbd"
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "bitmap":"b"}}' "return"
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-add",
-  "arguments":{"device":"nosuch"}}' "error" # Attempt to export missing node
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-add",
-  "arguments":{"device":"n"}}' "error" # Attempt to export same name twice
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "name":"n2",
-  "bitmap":"b2"}}' "error" # enabled vs. read-only
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "name":"n2",
-  "bitmap":"b3"}}' "error" # Missing bitmap
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "name":"n2", "writable":true,
-  "description":"some text", "bitmap":"b2"}}' "return"
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n", "node-name":"n",
+    "bitmaps":["b"]}}' "return"
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"nosuch", "node-name":"nosuch"}}' "error" # Attempt to export missing node
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n", "node-name":"n"}}' "error" # Attempt to export same name twice
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n2", "name":"n2", "node-name":"n",
+  "bitmaps":["b2"]}}' "error" # enabled vs. read-only
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n2", "name":"n2", "node-name":"n",
+  "bitmaps":["b3"]}}' "error" # Missing bitmap
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n2", "name":"n2", "node-name":"n",
+  "writable":true,
+  "description":"some text", "bitmaps":["b2"]}}' "return"
 _send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-add",
   "arguments":{"type": "nbd", "node-name":"n", "id":"n3", "name": "n3",
   "bitmaps":[{"node":"null","name":"b3"}]}}' "return"
@@ -198,12 +200,12 @@ echo
 echo "=== End qemu NBD server ==="
 echo
 
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-remove",
-  "arguments":{"name":"n"}}' "return"
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-remove",
-  "arguments":{"name":"n2"}}' "return"
-_send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-remove",
-  "arguments":{"name":"n2"}}' "error" # Attempt duplicate clean
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-del",
+  "arguments":{"id":"n"}}' "return"
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-del",
+  "arguments":{"id":"n2"}}' "return"
+_send_qemu_cmd $QEMU_HANDLE '{"execute":"block-export-del",
+  "arguments":{"id":"n2"}}' "error" # Attempt duplicate clean
 _send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-stop"}' "return"
 _send_qemu_cmd $QEMU_HANDLE '{"execute":"nbd-server-stop"}' "error" # Again
 
diff --git a/tests/qemu-iotests/223.out b/tests/qemu-iotests/223.out
index 5f5b42e2dc2..5f7a66afac4 100644
--- a/tests/qemu-iotests/223.out
+++ b/tests/qemu-iotests/223.out
@@ -43,8 +43,8 @@ wrote 2097152/2097152 bytes at offset 2097152
 
 === Set up NBD with normal access ===
 
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n", "node-name":"n"}}
 {"error": {"class": "GenericError", "desc": "NBD server not running"}}
 {"execute":"nbd-server-start",
   "arguments":{"addr":{"type":"unix",
@@ -55,26 +55,28 @@ wrote 2097152/2097152 bytes at offset 2097152
     "data":{"path":"SOCK_DIR/nbd1"}}}}
 {"error": {"class": "GenericError", "desc": "NBD server already running"}}
 exports available: 0
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "bitmap":"b"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n", "node-name":"n",
+    "bitmaps":["b"]}}
 {"return": {}}
-{"execute":"nbd-server-add",
-  "arguments":{"device":"nosuch"}}
-{"error": {"class": "GenericError", "desc": "Cannot find device='nosuch' nor node-name='nosuch'"}}
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"nosuch", "node-name":"nosuch"}}
+{"error": {"class": "GenericError", "desc": "Cannot find device='' nor node-name='nosuch'"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n", "node-name":"n"}}
 {"error": {"class": "GenericError", "desc": "Block export id 'n' is already in use"}}
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "name":"n2",
-  "bitmap":"b2"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n2", "name":"n2", "node-name":"n",
+  "bitmaps":["b2"]}}
 {"error": {"class": "GenericError", "desc": "Enabled bitmap 'b2' incompatible with readonly export"}}
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "name":"n2",
-  "bitmap":"b3"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n2", "name":"n2", "node-name":"n",
+  "bitmaps":["b3"]}}
 {"error": {"class": "GenericError", "desc": "Bitmap 'b3' is not found"}}
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "name":"n2", "writable":true,
-  "description":"some text", "bitmap":"b2"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n2", "name":"n2", "node-name":"n",
+  "writable":true,
+  "description":"some text", "bitmaps":["b2"]}}
 {"return": {}}
 {"execute":"block-export-add",
   "arguments":{"type": "nbd", "node-name":"n", "id":"n3", "name": "n3",
@@ -143,16 +145,16 @@ read 2097152/2097152 bytes at offset 2097152
 
 === End qemu NBD server ===
 
-{"execute":"nbd-server-remove",
-  "arguments":{"name":"n"}}
+{"execute":"block-export-del",
+  "arguments":{"id":"n"}}
 {"timestamp": {"seconds":  TIMESTAMP, "microseconds":  TIMESTAMP}, "event": "BLOCK_EXPORT_DELETED", "data": {"id": "n"}}
 {"return": {}}
-{"execute":"nbd-server-remove",
-  "arguments":{"name":"n2"}}
+{"execute":"block-export-del",
+  "arguments":{"id":"n2"}}
 {"timestamp": {"seconds":  TIMESTAMP, "microseconds":  TIMESTAMP}, "event": "BLOCK_EXPORT_DELETED", "data": {"id": "n2"}}
 {"return": {}}
-{"execute":"nbd-server-remove",
-  "arguments":{"name":"n2"}}
+{"execute":"block-export-del",
+  "arguments":{"id":"n2"}}
 {"error": {"class": "GenericError", "desc": "Export 'n2' is not found"}}
 {"execute":"nbd-server-stop"}
 {"timestamp": {"seconds":  TIMESTAMP, "microseconds":  TIMESTAMP}, "event": "BLOCK_EXPORT_DELETED", "data": {"id": "n3"}}
@@ -165,8 +167,8 @@ read 2097152/2097152 bytes at offset 2097152
 {"execute":"x-blockdev-set-iothread",
   "arguments":{"node-name":"n", "iothread":"io0"}}
 {"return": {}}
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n", "node-name":"n"}}
 {"error": {"class": "GenericError", "desc": "NBD server not running"}}
 {"execute":"nbd-server-start",
   "arguments":{"addr":{"type":"unix",
@@ -177,26 +179,28 @@ read 2097152/2097152 bytes at offset 2097152
     "data":{"path":"SOCK_DIR/nbd1"}}}}
 {"error": {"class": "GenericError", "desc": "NBD server already running"}}
 exports available: 0
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "bitmap":"b"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n", "node-name":"n",
+    "bitmaps":["b"]}}
 {"return": {}}
-{"execute":"nbd-server-add",
-  "arguments":{"device":"nosuch"}}
-{"error": {"class": "GenericError", "desc": "Cannot find device='nosuch' nor node-name='nosuch'"}}
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"nosuch", "node-name":"nosuch"}}
+{"error": {"class": "GenericError", "desc": "Cannot find device='' nor node-name='nosuch'"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n", "node-name":"n"}}
 {"error": {"class": "GenericError", "desc": "Block export id 'n' is already in use"}}
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "name":"n2",
-  "bitmap":"b2"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n2", "name":"n2", "node-name":"n",
+  "bitmaps":["b2"]}}
 {"error": {"class": "GenericError", "desc": "Enabled bitmap 'b2' incompatible with readonly export"}}
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "name":"n2",
-  "bitmap":"b3"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n2", "name":"n2", "node-name":"n",
+  "bitmaps":["b3"]}}
 {"error": {"class": "GenericError", "desc": "Bitmap 'b3' is not found"}}
-{"execute":"nbd-server-add",
-  "arguments":{"device":"n", "name":"n2", "writable":true,
-  "description":"some text", "bitmap":"b2"}}
+{"execute":"block-export-add",
+  "arguments":{"type":"nbd", "id":"n2", "name":"n2", "node-name":"n",
+  "writable":true,
+  "description":"some text", "bitmaps":["b2"]}}
 {"return": {}}
 {"execute":"block-export-add",
   "arguments":{"type": "nbd", "node-name":"n", "id":"n3", "name": "n3",
@@ -265,16 +269,16 @@ read 2097152/2097152 bytes at offset 2097152
 
 === End qemu NBD server ===
 
-{"execute":"nbd-server-remove",
-  "arguments":{"name":"n"}}
+{"execute":"block-export-del",
+  "arguments":{"id":"n"}}
 {"timestamp": {"seconds":  TIMESTAMP, "microseconds":  TIMESTAMP}, "event": "BLOCK_EXPORT_DELETED", "data": {"id": "n"}}
 {"return": {}}
-{"execute":"nbd-server-remove",
-  "arguments":{"name":"n2"}}
+{"execute":"block-export-del",
+  "arguments":{"id":"n2"}}
 {"timestamp": {"seconds":  TIMESTAMP, "microseconds":  TIMESTAMP}, "event": "BLOCK_EXPORT_DELETED", "data": {"id": "n2"}}
 {"return": {}}
-{"execute":"nbd-server-remove",
-  "arguments":{"name":"n2"}}
+{"execute":"block-export-del",
+  "arguments":{"id":"n2"}}
 {"error": {"class": "GenericError", "desc": "Export 'n2' is not found"}}
 {"execute":"nbd-server-stop"}
 {"timestamp": {"seconds":  TIMESTAMP, "microseconds":  TIMESTAMP}, "event": "BLOCK_EXPORT_DELETED", "data": {"id": "n3"}}
-- 
2.56.1


