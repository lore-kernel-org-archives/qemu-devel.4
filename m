Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF01606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g4UVcS5P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftxt-0007Xu-Fv; Tue, 22 Dec 2026 02:07:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftxJ-0007Bf-4P
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftx9-0001IO-L1
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797923190;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RXxvSPoQK0mPl9rsI94SxmLQIOV/fvJoesxQUCZFk1Q=;
 b=g4UVcS5PI672712BuXNmu/ywhU0dH2wp8uosgUbdAwEGMgTr8sK8868OnqjKG19BQHNYgw
 cmKEfPDSOnWfF14ywKfRyW/GLPIbX8QaUza9ebKr/N0YOCGYBuLpqQncSkve66uRnA7xpQ
 bC0C7KwP/01P6wqA6EMvO8kkI5WMSlY=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-640-AfVLMHTGMVS6DYbE56st6Q-1; Tue,
 22 Dec 2026 07:06:27 +0000
X-MC-Unique: AfVLMHTGMVS6DYbE56st6Q-1
X-Mimecast-MFC-AGG-ID: AfVLMHTGMVS6DYbE56st6Q_1797923186
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5B54719560A2; Tue, 22 Dec 2026 07:06:26 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.2])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D8CCF1800488; Tue, 22 Dec 2026 07:06:25 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 71072222B1D0; Tue, 22 Dec 2026 08:06:18 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, eblake@redhat.com, kwolf@redhat.com,
 lukasstraub2@web.de
Subject: [PATCH RFC 19/23] nbd: Drop deprecated nbd-server-add,
 nbd-server-remove
Date: Tue, 22 Dec 2026 08:06:14 +0100
Message-ID: <20261222070618.636228-20-armbru@redhat.com>
In-Reply-To: <20261222070618.636228-1-armbru@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124; envelope-from=armbru@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

Iotest 140 tests automatic removal of export when the node goes away.
Applies only exports made with nbd-server-add.  Delete the test.

Iotest 205 is (FIXME partly?) redundant with 307.  Delete it.

FIXME iotests 147 and 194 still use nbd-server-add!

FIXME docs/block-replication.txt docs/system/qemu-colo.rst still use
nbd-server-add!

Signed-off-by: Markus Armbruster <armbru@redhat.com>
---
 docs/about/deprecated.rst       |   7 --
 docs/about/removed-features.rst |   7 ++
 docs/block-replication.txt      |   5 +-
 docs/system/qemu-colo.rst       |   4 +-
 qapi/block-export.json          |  69 --------------
 blockdev-nbd.c                  |  80 ----------------
 tests/qemu-iotests/140          | 108 ----------------------
 tests/qemu-iotests/140.out      |  24 -----
 tests/qemu-iotests/147          |   1 +
 tests/qemu-iotests/194          |   1 +
 tests/qemu-iotests/205          | 158 --------------------------------
 tests/qemu-iotests/205.out      |   5 -
 12 files changed, 16 insertions(+), 453 deletions(-)
 delete mode 100755 tests/qemu-iotests/140
 delete mode 100644 tests/qemu-iotests/140.out
 delete mode 100755 tests/qemu-iotests/205
 delete mode 100644 tests/qemu-iotests/205.out

diff --git a/docs/about/deprecated.rst b/docs/about/deprecated.rst
index 5ab329705b6..d017b5d04cc 100644
--- a/docs/about/deprecated.rst
+++ b/docs/about/deprecated.rst
@@ -113,13 +113,6 @@ Use argument value ``null`` instead.
 
 Use arguments ``base-node`` and ``top-node`` instead.
 
-``nbd-server-add`` and ``nbd-server-remove`` (since 5.2)
-''''''''''''''''''''''''''''''''''''''''''''''''''''''''
-
-Use the more generic commands ``block-export-add`` and ``block-export-del``
-instead.  As part of this deprecation, where ``nbd-server-add`` used a
-single ``bitmap``, the new ``block-export-add`` uses a list of ``bitmaps``.
-
 ``query-qmp-schema`` return value member ``values`` (since 6.2)
 '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
 
diff --git a/docs/about/removed-features.rst b/docs/about/removed-features.rst
index 3a05891db2b..46edb4b6ec9 100644
--- a/docs/about/removed-features.rst
+++ b/docs/about/removed-features.rst
@@ -810,6 +810,13 @@ so the concept of an 'unavailable' trace event no longer exists.
 The ``TraceEventState`` value ``unavailable`` can thus never
 be reported and has been removed from the schema.
 
+``nbd-server-add`` and ``nbd-server-remove`` (removed in 8.0)
+'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
+
+Replaced by the more generic commands ``block-export-add`` and
+``block-export-del``.  Where ``nbd-server-add`` used a single
+``bitmap``, ``block-export-add`` uses a list of ``bitmaps``.
+
 Human Monitor Protocol (HMP) commands
 -------------------------------------
 
diff --git a/docs/block-replication.txt b/docs/block-replication.txt
index e1b28a6cc11..ff58fb883f6 100644
--- a/docs/block-replication.txt
+++ b/docs/block-replication.txt
@@ -156,6 +156,7 @@ Primary:
          children.0.driver=raw
 
   Run qmp command in primary qemu:
+.. TODO either use a proper QMP command, or use HMP
     { "execute": "human-monitor-command",
       "arguments": {
           "command-line": "drive_add -n buddy driver=replication,mode=primary,file.driver=nbd,file.host=xxxx,file.port=xxxx,file.export=colo1,node-name=nbd_client1"
@@ -200,6 +201,7 @@ Secondary:
           }
       }
     }
+.. FIXME use block-export-add
     { "execute": "nbd-server-add",
       "arguments": {
           "device": "colo1",
@@ -211,7 +213,7 @@ Secondary:
   1. The export name in secondary QEMU command line is the secondary
      disk's id.
   2. The export name for the same disk must be the same
-  3. The qmp command nbd-server-start and nbd-server-add must be run
+  3. The qmp command nbd-server-start and block-export-add must be run
      before running the qmp command migrate on primary QEMU
   4. Active disk, hidden disk and nbd target's length should be the
      same.
@@ -229,6 +231,7 @@ Primary:
         "child": "children.1"
     }
   }
+.. TODO either use a proper QMP command, or use HMP
   { "execute": "human-monitor-command",
     "arguments": {
         "command-line": "drive_del xxxx"
diff --git a/docs/system/qemu-colo.rst b/docs/system/qemu-colo.rst
index d45586acd89..294cd06eaa3 100644
--- a/docs/system/qemu-colo.rst
+++ b/docs/system/qemu-colo.rst
@@ -226,13 +226,15 @@ any IP's here, except for the ``$primary_ip`` variable::
 
 **3.** On Secondary VM's QEMU monitor, issue command::
 
+.. FIXME use block-export-add
+
     {"execute":"qmp_capabilities"}
     {"execute": "migrate-set-capabilities", "arguments": {"capabilities": [ {"capability": "return-path", "state": true }, {"capability": "x-colo", "state": true } ] } }
     {"execute": "nbd-server-start", "arguments": {"addr": {"type": "inet", "data": {"host": "0.0.0.0", "port": "9999"} } } }
     {"execute": "nbd-server-add", "arguments": {"device": "parent0", "writable": true } }
 
 Note:
-  a. The qmp command ``nbd-server-start`` and ``nbd-server-add`` must be run
+  a. The qmp command ``nbd-server-start`` and ``block-export-add`` must be run
      before running the qmp command migrate on primary QEMU
   b. Active disk, hidden disk and nbd target's length should be the
      same.
diff --git a/qapi/block-export.json b/qapi/block-export.json
index 77ee189addc..700e1ef8532 100644
--- a/qapi/block-export.json
+++ b/qapi/block-export.json
@@ -211,49 +211,6 @@
             '*logical-block-size': 'size',
             '*serial': 'str' } }
 
-##
-# @NbdServerAddOptions:
-#     An NBD block export, per legacy `nbd-server-add` command.
-#
-# @device: The device name or node name of the node to be exported
-#
-# @writable: Whether clients should be able to write to the device via
-#     the NBD connection (default false).
-#
-# @bitmap: Also export a single dirty bitmap reachable from @device,
-#     so the NBD client can use NBD_OPT_SET_META_CONTEXT with the
-#     metadata context name "qemu:dirty-bitmap:BITMAP" to inspect the
-#     bitmap (since 4.0).
-#
-# Since: 5.0
-##
-{ 'struct': 'NbdServerAddOptions',
-  'base': 'BlockExportOptionsNbdBase',
-  'data': { 'device': 'str',
-            '*writable': 'bool', '*bitmap': 'str' } }
-
-##
-# @nbd-server-add:
-#     Export a block node to QEMU's embedded NBD server.
-#
-# The export name will be used as the id for the resulting block
-# export.
-#
-# Features:
-#
-# @deprecated: This command is deprecated.  Use `block-export-add`
-#     instead.
-#
-# Errors:
-#     - if the server is not running
-#     - if an export with the same name already exists
-#
-# Since: 1.3
-##
-{ 'command': 'nbd-server-add',
-  'data': 'NbdServerAddOptions', 'boxed': true, 'features': ['deprecated'],
-  'allow-preconfig': true }
-
 ##
 # @BlockExportRemoveMode:
 #     Mode for removing a block export.
@@ -276,32 +233,6 @@
 ##
 {'enum': 'BlockExportRemoveMode', 'data': ['safe', 'hard']}
 
-##
-# @nbd-server-remove:
-#     Remove NBD export by name.
-#
-# @name: Block export id.
-#
-# @mode: Mode of command operation.  See `BlockExportRemoveMode`
-#     description.  Default is 'safe'.
-#
-# Features:
-#
-# @deprecated: This command is deprecated.  Use `block-export-del`
-#     instead.
-#
-# Errors:
-#     - if the server is not running
-#     - if export is not found
-#     - if mode is 'safe' and there are existing connections
-#
-# Since: 2.12
-##
-{ 'command': 'nbd-server-remove',
-  'data': {'name': 'str', '*mode': 'BlockExportRemoveMode'},
-  'features': ['deprecated'],
-  'allow-preconfig': true }
-
 ##
 # @nbd-server-stop:
 #     Stop QEMU's embedded NBD server, and unregister all devices
diff --git a/blockdev-nbd.c b/blockdev-nbd.c
index a397a78b90a..0b471c7e7db 100644
--- a/blockdev-nbd.c
+++ b/blockdev-nbd.c
@@ -241,86 +241,6 @@ void qmp_nbd_server_start(bool has_handshake_max_secs,
     qapi_free_SocketAddress(addr_flat);
 }
 
-void qmp_nbd_server_add(NbdServerAddOptions *arg, Error **errp)
-{
-    BlockExport *export;
-    BlockDriverState *bs;
-    BlockBackend *on_eject_blk;
-    BlockExportOptions *export_opts;
-
-    bs = bdrv_lookup_bs(arg->device, arg->device, errp);
-    if (!bs) {
-        return;
-    }
-
-    if (!arg->name) {
-        arg->name = g_strdup(arg->device);
-    }
-
-    export_opts = g_new(BlockExportOptions, 1);
-    *export_opts = (BlockExportOptions) {
-        .type                   = BLOCK_EXPORT_TYPE_NBD,
-        .id                     = g_strdup(arg->name),
-        .node_name              = g_strdup(bdrv_get_node_name(bs)),
-        .has_writable           = arg->has_writable,
-        .writable               = arg->writable,
-    };
-    QAPI_CLONE_MEMBERS(BlockExportOptionsNbdBase, &export_opts->u.nbd,
-                       qapi_NbdServerAddOptions_base(arg));
-    if (arg->bitmap) {
-        BlockDirtyBitmapOrStr *el = g_new(BlockDirtyBitmapOrStr, 1);
-
-        *el = (BlockDirtyBitmapOrStr) {
-            .type = QTYPE_QSTRING,
-            .u.local = g_strdup(arg->bitmap),
-        };
-        export_opts->u.nbd.has_bitmaps = true;
-        QAPI_LIST_PREPEND(export_opts->u.nbd.bitmaps, el);
-    }
-
-    /*
-     * nbd-server-add doesn't complain when a read-only device should be
-     * exported as writable, but simply downgrades it. This is an error with
-     * block-export-add.
-     */
-    if (bdrv_is_read_only(bs)) {
-        export_opts->has_writable = true;
-        export_opts->writable = false;
-    }
-
-    export = blk_exp_add(export_opts, errp);
-    if (!export) {
-        goto fail;
-    }
-
-    /*
-     * nbd-server-add removes the export when the named BlockBackend used for
-     * @device goes away.
-     */
-    on_eject_blk = blk_by_name(arg->device);
-    if (on_eject_blk) {
-        nbd_export_set_on_eject_blk(export, on_eject_blk);
-    }
-
-fail:
-    qapi_free_BlockExportOptions(export_opts);
-}
-
-void qmp_nbd_server_remove(const char *name,
-                           bool has_mode, BlockExportRemoveMode mode,
-                           Error **errp)
-{
-    BlockExport *exp;
-
-    exp = blk_exp_find(name);
-    if (exp && exp->drv->type != BLOCK_EXPORT_TYPE_NBD) {
-        error_setg(errp, "Block export '%s' is not an NBD export", name);
-        return;
-    }
-
-    qmp_block_export_del(name, has_mode, mode, errp);
-}
-
 void qmp_nbd_server_stop(Error **errp)
 {
     if (!nbd_server) {
diff --git a/tests/qemu-iotests/140 b/tests/qemu-iotests/140
deleted file mode 100755
index aa09a831799..00000000000
--- a/tests/qemu-iotests/140
+++ /dev/null
@@ -1,108 +0,0 @@
-#!/usr/bin/env bash
-# group: rw auto quick
-#
-# Test case for ejecting a BlockBackend with an NBD server attached to it
-#
-# Verify that the NBD server stops offering the drive when ejecting a
-# BlockDriverState tree from a BlockBackend (that is, a medium from a
-# drive) exposed via an NBD server.
-#
-# Copyright (C) 2016 Red Hat, Inc.
-#
-# This program is free software; you can redistribute it and/or modify
-# it under the terms of the GNU General Public License as published by
-# the Free Software Foundation; either version 2 of the License, or
-# (at your option) any later version.
-#
-# This program is distributed in the hope that it will be useful,
-# but WITHOUT ANY WARRANTY; without even the implied warranty of
-# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
-# GNU General Public License for more details.
-#
-# You should have received a copy of the GNU General Public License
-# along with this program.  If not, see <http://www.gnu.org/licenses/>.
-#
-
-
-seq="$(basename $0)"
-echo "QA output created by $seq"
-
-status=1	# failure is the default!
-
-_cleanup()
-{
-    _cleanup_qemu
-    _cleanup_test_img
-    rm -f "$SOCK_DIR/nbd"
-}
-trap "_cleanup; exit \$status" 0 1 2 3 15
-
-# get standard environment, filters and checks
-. ./common.rc
-. ./common.filter
-. ./common.qemu
-
-_supported_fmt generic
-_supported_proto file fuse
-_supported_os Linux
-
-_make_test_img 64k
-
-$QEMU_IO -c 'write -P 42 0 64k' "$TEST_IMG" | _filter_qemu_io
-
-if test "$IMGOPTSSYNTAX" = "true"
-then
-    SYSEMU_DRIVE_ARG=if=none,media=cdrom,id=drv,"$TEST_IMG"
-else
-    SYSEMU_DRIVE_ARG=if=none,media=cdrom,id=drv,file="$TEST_IMG",driver=$IMGFMT
-fi
-
-keep_stderr=y \
-_launch_qemu -drive $SYSEMU_DRIVE_ARG \
-    2> >(_filter_nbd)
-
-_send_qemu_cmd $QEMU_HANDLE \
-    "{ 'execute': 'qmp_capabilities' }" \
-    'return'
-
-_send_qemu_cmd $QEMU_HANDLE \
-    "{ 'execute': 'nbd-server-start',
-       'arguments': { 'addr': { 'type': 'unix',
-                                'data': { 'path': '$SOCK_DIR/nbd' }}}}" \
-    'return'
-
-_send_qemu_cmd $QEMU_HANDLE \
-    "{ 'execute': 'nbd-server-add',
-       'arguments': { 'device': 'drv' }}" \
-    'return'
-
-$QEMU_IO_PROG -f raw -r -c 'read -P 42 0 64k' \
-    "nbd+unix:///drv?socket=$SOCK_DIR/nbd" 2>&1 \
-    | _filter_qemu_io | _filter_nbd
-
-# The order of 'return' and the BLOCK_EXPORT_DELETED event is undefined. Just
-# wait until we've twice seen one of them. Filter the 'return' line out so that
-# the output is defined.
-_send_qemu_cmd $QEMU_HANDLE \
-    "{ 'execute': 'eject',
-       'arguments': { 'device': 'drv' }}" \
-    'return\|BLOCK_EXPORT_DELETED' |
-    grep -v 'return'
-
-_send_qemu_cmd $QEMU_HANDLE '' 'return\|BLOCK_EXPORT_DELETED' |
-    grep -v 'return'
-
-$QEMU_IO_PROG -f raw -r -c close \
-    "nbd+unix:///drv?socket=$SOCK_DIR/nbd" 2>&1 \
-    | _filter_qemu_io | _filter_nbd
-
-_send_qemu_cmd $QEMU_HANDLE \
-    "{ 'execute': 'quit' }" \
-    'return'
-
-wait=1 _cleanup_qemu
-
-# success, all done
-echo '*** done'
-rm -f $seq.full
-status=0
diff --git a/tests/qemu-iotests/140.out b/tests/qemu-iotests/140.out
deleted file mode 100644
index 32866440aed..00000000000
--- a/tests/qemu-iotests/140.out
+++ /dev/null
@@ -1,24 +0,0 @@
-QA output created by 140
-Formatting 'TEST_DIR/t.IMGFMT', fmt=IMGFMT size=65536
-wrote 65536/65536 bytes at offset 0
-64 KiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
-{ 'execute': 'qmp_capabilities' }
-{"return": {}}
-{ 'execute': 'nbd-server-start',
-       'arguments': { 'addr': { 'type': 'unix',
-                                'data': { 'path': 'SOCK_DIR/nbd' }}}}
-{"return": {}}
-{ 'execute': 'nbd-server-add',
-       'arguments': { 'device': 'drv' }}
-{"return": {}}
-read 65536/65536 bytes at offset 0
-64 KiB, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
-{ 'execute': 'eject',
-       'arguments': { 'device': 'drv' }}
-{"timestamp": {"seconds":  TIMESTAMP, "microseconds":  TIMESTAMP}, "event": "BLOCK_EXPORT_DELETED", "data": {"id": "drv"}}
-qemu-io: can't open device nbd+unix:///drv?socket=SOCK_DIR/nbd: Requested export not available
-server reported: export 'drv' not present
-{ 'execute': 'quit' }
-{"timestamp": {"seconds":  TIMESTAMP, "microseconds":  TIMESTAMP}, "event": "SHUTDOWN", "data": {"guest": false, "reason": "host-qmp-quit"}}
-{"return": {}}
-*** done
diff --git a/tests/qemu-iotests/147 b/tests/qemu-iotests/147
index 3e14bd389a4..c2c74164d74 100755
--- a/tests/qemu-iotests/147
+++ b/tests/qemu-iotests/147
@@ -155,6 +155,7 @@ class BuiltinNBD(NBDBlockdevAddBase):
             return False
         self.assert_qmp(result, 'return', {})
 
+        # FIXME convert to block-export-add
         if export_name is None:
             self.server.cmd('nbd-server-add', device='nbd-export')
         else:
diff --git a/tests/qemu-iotests/194 b/tests/qemu-iotests/194
index 806624394db..d0974933722 100755
--- a/tests/qemu-iotests/194
+++ b/tests/qemu-iotests/194
@@ -48,6 +48,7 @@ with iotests.FilePath('source.img') as source_img_path, \
 
     iotests.log('Launching NBD server on destination...')
     iotests.log(dest_vm.qmp('nbd-server-start', addr={'type': 'unix', 'data': {'path': nbd_sock_path}}))
+    # FIXME convert to block-export-add
     iotests.log(dest_vm.qmp('nbd-server-add', device='drive0', writable=True))
 
     iotests.log('Starting `drive-mirror` on source...')
diff --git a/tests/qemu-iotests/205 b/tests/qemu-iotests/205
deleted file mode 100755
index 3ed3ed233ac..00000000000
--- a/tests/qemu-iotests/205
+++ /dev/null
@@ -1,158 +0,0 @@
-#!/usr/bin/env python3
-# group: rw quick
-#
-# Tests for qmp command nbd-server-remove.
-#
-# Copyright (c) 2017 Virtuozzo International GmbH
-#
-# This program is free software; you can redistribute it and/or modify
-# it under the terms of the GNU General Public License as published by
-# the Free Software Foundation; either version 2 of the License, or
-# (at your option) any later version.
-#
-# This program is distributed in the hope that it will be useful,
-# but WITHOUT ANY WARRANTY; without even the implied warranty of
-# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
-# GNU General Public License for more details.
-#
-# You should have received a copy of the GNU General Public License
-# along with this program.  If not, see <http://www.gnu.org/licenses/>.
-#
-
-import os
-import sys
-import iotests
-import time
-from iotests import qemu_img_create, qemu_io, filter_qemu_io, QemuIoInteractive
-
-nbd_sock = os.path.join(iotests.sock_dir, 'nbd_sock')
-nbd_uri = 'nbd+unix:///exp?socket=' + nbd_sock
-disk = os.path.join(iotests.test_dir, 'disk')
-
-
-class TestNbdServerRemove(iotests.QMPTestCase):
-    def setUp(self):
-        qemu_img_create('-f', iotests.imgfmt, disk, '1M')
-
-        self.vm = iotests.VM().add_drive(disk)
-        self.vm.launch()
-
-        address = {
-            'type': 'unix',
-            'data': {
-                'path': nbd_sock
-            }
-        }
-
-        self.vm.cmd('nbd-server-start', addr=address)
-        self.vm.cmd('nbd-server-add', device='drive0', name='exp')
-
-    def tearDown(self):
-        self.vm.shutdown()
-        os.remove(nbd_sock)
-        os.remove(disk)
-
-    def remove_export(self, name, mode=None):
-        if mode is None:
-            return self.vm.qmp('nbd-server-remove', name=name)
-        else:
-            return self.vm.qmp('nbd-server-remove', name=name, mode=mode)
-
-    def assertExportNotFound(self, name):
-        result = self.vm.qmp('nbd-server-remove', name=name)
-        desc = result.get('error', {}).get('desc', '')
-        self.assertIn(desc, ("Export '%s' is not found" % name,
-                             "Export '%s' is already shutting down" % name))
-
-    def assertExistingClients(self, result):
-        self.assert_qmp(result, 'error/desc', "export 'exp' still in use")
-
-    def assertReadOk(self, qemu_io_output):
-        self.assertEqual(
-                filter_qemu_io(qemu_io_output).strip(),
-                'read 512/512 bytes at offset 0\n' +
-                '512 bytes, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)')
-
-    def assertReadFailed(self, qemu_io_output):
-        self.assertEqual(filter_qemu_io(qemu_io_output).strip(),
-                         'qemu-io: read failed: Input/output error')
-
-    def assertConnectFailed(self, qemu_io_output):
-        self.assertEqual(filter_qemu_io(qemu_io_output).strip(),
-                         "qemu-io: can't open device " + nbd_uri +
-                         ": Requested export not available\n"
-                         "server reported: export 'exp' not present")
-
-    def do_test_connect_after_remove(self, mode=None):
-        args = ('-r', '-f', 'raw', '-c', 'read 0 512', nbd_uri)
-        self.assertReadOk(qemu_io(*args).stdout)
-
-        result = self.remove_export('exp', mode)
-        self.assert_qmp(result, 'return', {})
-
-        self.assertExportNotFound('exp')
-        self.assertConnectFailed(qemu_io(*args, check=False).stdout)
-
-    def test_connect_after_remove_default(self):
-        self.do_test_connect_after_remove()
-
-    def test_connect_after_remove_safe(self):
-        self.do_test_connect_after_remove('safe')
-
-    def test_connect_after_remove_force(self):
-        self.do_test_connect_after_remove('hard')
-
-    def do_test_remove_during_connect_safe(self, mode=None):
-        qio = QemuIoInteractive('-r', '-f', 'raw', nbd_uri)
-        self.assertReadOk(qio.cmd('read 0 512'))
-
-        result = self.remove_export('exp', mode)
-        self.assertExistingClients(result)
-
-        self.assertReadOk(qio.cmd('read 0 512'))
-
-        qio.close()
-
-        result = self.remove_export('exp', mode)
-        self.assert_qmp(result, 'return', {})
-
-        self.assertExportNotFound('exp')
-
-    def test_remove_during_connect_default(self):
-        self.do_test_remove_during_connect_safe()
-
-    def test_remove_during_connect_safe(self):
-        self.do_test_remove_during_connect_safe('safe')
-
-    def test_remove_during_connect_hard(self):
-        qio = QemuIoInteractive('-r', '-f', 'raw', nbd_uri)
-        self.assertReadOk(qio.cmd('read 0 512'))
-
-        result = self.remove_export('exp', 'hard')
-        self.assert_qmp(result, 'return', {})
-
-        self.assertReadFailed(qio.cmd('read 0 512'))
-        self.assertExportNotFound('exp')
-
-        qio.close()
-
-    def test_remove_during_connect_safe_hard(self):
-        qio = QemuIoInteractive('-r', '-f', 'raw', nbd_uri)
-        self.assertReadOk(qio.cmd('read 0 512'))
-
-        result = self.remove_export('exp', 'safe')
-        self.assertExistingClients(result)
-
-        self.assertReadOk(qio.cmd('read 0 512'))
-
-        result = self.remove_export('exp', 'hard')
-        self.assert_qmp(result, 'return', {})
-
-        self.assertExportNotFound('exp')
-        self.assertReadFailed(qio.cmd('read 0 512'))
-        qio.close()
-
-
-if __name__ == '__main__':
-    iotests.main(supported_fmts=['raw'],
-                 supported_protocols=['nbd'])
diff --git a/tests/qemu-iotests/205.out b/tests/qemu-iotests/205.out
deleted file mode 100644
index 2f7d3902f23..00000000000
--- a/tests/qemu-iotests/205.out
+++ /dev/null
@@ -1,5 +0,0 @@
-.......
-----------------------------------------------------------------------
-Ran 7 tests
-
-OK
-- 
2.56.1


