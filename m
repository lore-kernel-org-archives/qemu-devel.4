Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5C0606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VyhIRJh5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqcM-0007q6-P7; Wed, 30 Dec 2026 05:09:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqcL-0007pu-Jt
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:09:13 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqcI-0003Oh-M1
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:09:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798625348;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=aXVYn6TfC2aC12teLuIft83xSMoXOetNSBxQLoJTCsU=;
 b=VyhIRJh5Y3BJxXPgSbSodKkgduj9uAryg7DYoyFx8A7fBsTthDPwkuTI9HZKhgB91Xpywj
 nCV3SdVrchc3CwCDCFcpO/hxvOd/jn3Em1vI6B0yk7PliGPQ6wPoWj/SGYsoLZ3hhHyanS
 Jw3OSb8ae5XnvVP5H7JeS2duWs3eu54=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-673-a-Sb9cQRPt2DB-otXhgFPA-1; Wed,
 30 Dec 2026 10:09:05 +0000
X-MC-Unique: a-Sb9cQRPt2DB-otXhgFPA-1
X-Mimecast-MFC-AGG-ID: a-Sb9cQRPt2DB-otXhgFPA_1798625345
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5C77A180049D; Wed, 30 Dec 2026 10:09:04 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B06A3420; Wed, 30 Dec 2026 10:09:02 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH v9 00/25] vhost-user-gpu fixes
Date: Wed, 30 Dec 2026 14:08:43 +0400
Message-Id: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XRz07DMAwG8Fepcp6Rnbj5sxPvgTgkqcuCxDY1W
 wWa9u6o40CjwtGSf1/0OTdVZSpS1b67qUnmUsvpqPZd2HUqH+LxTaAMat8pjdoSkYZS61WAPXs
 YOAw2DV5cYrXr1HmSsXw+wl5ef+Z6Te+SL0vCsnEo9XKavh6vzbTs/Rk8EyBESZHyKDqjeZ5kO
 MTLUz59qCV51mtrGqsBwRpiYms55bix5n9rACF44TEacU7SxvLKam4sA4LmEExmZ+2YN7b/tRq
 psT0gJCfsXPLGe9pYu7btrSwgZPS9NWM0Q9r2dWvrG+uWvolDIhOdpm1fv7KEjfXLH4VeIwWHK
 WFj7/f7N1bA7OhbAgAA
X-Change-ID: 20261112-issue-4848-d49d6bd8e7b4
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=6934;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=l4dvsqpGMPcYn3OLfT+tNy6gToyWZQ4PO59V6Ouy20s=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg5YrYgl479zoo5AKjRnTTRCra4ieo0Mx2Zk
 aQJ5wY/ck+JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYOQAKCRDa6OEJdZac
 5Xs2EACQcG3mfFqehIuPxYPnmDYDJHB8MCznrKp704/0sbJrnEgDFoW37FumeWxdgAjpwro02Vr
 rAPhEpsyDU+gCfwva5B0yWCoYoVArWKWg3zBU8aXcd0//VoX2Qx3KZRBBBlkpxx3n9/3luDaCai
 wSelqbypkioA4AEfikRHO83i63XH2ufAeXjZPtjniuIm/ZkCVsVzHjv5Ow/KdnzdnBr6dWGEBPQ
 EJQDh/aT2oNZu4NWGH0WnMI+q4WMOniA5l6YbnEBCGch1cLFWuvKO5w/sgsNEtsRo3e6NHCPS7D
 XQV75Ccp/GsksihBU/tGFOYvokDRWbW5qjMQBaHVKjJR4TxF0xXcs0M55/+xAxc2KZY/iHSmmbP
 gSsWfOGqELuo9m8TVasutAUMtxEFnONN9l7K02zWaZr/mGcptsWlASTDPGLHGhORUNibfBkf4Ec
 YpTcyL/sQ6+t+xjXxpoWYIrNkTVnydDxuXvlwvQKomyObczSfYBfDxF4SPKub0Nt35GFBaiNCoE
 7rdfsUw4X8k5NMqOgVpER+dTOfodiRxgxDP2EscnRczZHB4gLuE2MUwN+OhqpCqOCZbD5AXBAb/
 3Y7tbiVBirPhxBCp3Xhn4hrVKWzzuEypcS77KIrd8msYmQ5pzKBPH6mm/YatW4mfBpzGE63rtv+
 wJlZYTNeW7jWklw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

Dmitry reported a handful of vhost-user-gpu issues (#4847-4849): crash
when a command waits for a reply and a fence is signaled (#4848), guest
losing display when the device is restarted (#4849), or main loop
spinning on bad descriptor (#4847). The first patches address those.

The rest are problems found while working through the code: scanout
sizes are not checked, the 2D scanout path frees a surface it does not
own and leaks the dmabuf, the console is not resized on dmabuf scanout,
and the exported dmabuf is imported with the wrong stride in some
setups.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
Changes in v9:
- address Akihiko's v8 review:
  - fail the command when exporting the dmabuf fd fails
  - update use_modifiers before resuming the control queue
  - reply to undersized GET_EDID and DMABUF_UPDATE requests
  - handle display socket EOF
  - drop the scanout state reset requirement from the socket lifetime
    documentation
- pick up Reviewed-by tags from Akihiko
- Link to v8: https://lore.kernel.org/qemu-devel/20261210-issue-4848-v8-0-a95201970bb0@redhat.com

Changes in v8:
- address Akihiko's v7 review:
 - cope with gpu socket reuse
 - in reply-discard, resume the queue on error path too
 - removed scanout buffer bound check
 - check scanout bounds when dim is 0 too
 - check info.has_dmabuf_export to avoid returning planes/modifiers garbage
- add GET_EDID backend/frontend fixes
- add a few vhost-user-gpu.rst doc patches
- Link to v7: https://lore.kernel.org/qemu-devel/20261208-issue-4848-v7-0-9b49b13a721b@redhat.com

Changes in v7:
- address Akihiko's v6 review:
 - vg_set_scanout: only update on success
 - keep enough state to consume the outstanding reply on queue
   stop/restart
 - drop dmabuf format check
 - share the scanout validation logic between virtio & vhost-user
 - fix a fd leak on error
- Link to v6: https://lore.kernel.org/qemu-devel/20261202-issue-4848-v6-0-c08563fa3dba@redhat.com

Changes in v6:
- address Akihiko's v5 review:
  - keep the display socket when the control queue stops, close it only
    when the frontend sends a new one, and resume the control queue after
    accepting it
  - do not report a send failure for resource unref and scanout disable,
    since the operation has already been completed on the backend
  - validate scanout bounds and stride in the backend too, so invalid
    scanouts fail the guest command instead of being silently dropped
  - validate the scanout size before clearing the previous surface
- add "hw/display/vhost-user-gpu: honor the dmabuf scanout origin"
- check the dmabuf stride against the scanout bpp in the frontend
- reject multi-planar resources
- Link to v5: https://lore.kernel.org/qemu-devel/20261201-issue-4848-v5-0-b7e477b83881@redhat.com

Changes in v5:
- split "reset the frontend socket on stop and start" into smaller patches
- loop on short reads/writes instead of failing, use MSG_NOSIGNAL
- only complete the pending command while the control queue is started
- add scanout size and dmabuf bounds checks in the frontend
- free the pending 2D scanout surface on reset
- vg_wait_cancel() takes a "complete" argument, so that completing the
  pending command on queue stop is explicit
- resume the control queue when a cursor update fails to send
- add "don't reply to a DMABUF update after a stop" and "keep the display
  socket while running" frontend patches, before the matching backend ones
- check the scanout size on both 2D and dmabuf paths
- split "fix scanout bookkeeping on the 2D path" in two
- log invalid dmabuf scanouts as guest errors
- move the #4847 fix earlier, add Fixes: tags
- Link to v4: https://lore.kernel.org/qemu-devel/20261124-issue-4848-v4-0-24993c4766fc@redhat.com

Changes in v4:
- replace vg_wait_drop() with vg_wait_cancel() when queue stopped
- drop patch 3 & 4 #4846, waiting for Akihiko series ("[PATCH v3 0/9] virtio-gpu: Do not wait for the main thread during reset")
- Link to v3: https://lore.kernel.org/qemu-devel/20261113-issue-4848-v3-0-98e4fa3e77eb@redhat.com

Changes in v3:
- fix crash on finalize
- replace Dmitry email address
- Link to v2: https://lore.kernel.org/qemu-devel/20261113-issue-4848-v2-0-631414664bca@redhat.com

Changes in v2:
- add "hw/display/vhost-user-gpu: reset scanouts on the main loop"
  patch, similar to virtio-gpu
- add Tested-by tags
- Link to v1: https://lore.kernel.org/qemu-devel/20261112-issue-4848-v1-0-aeba1cfe2c03@redhat.com

---
Marc-André Lureau (25):
      contrib/vhost-user-gpu: don't fence commands waiting for a reply
      hw/display/vhost-user-gpu: don't set an fd handler without a socket
      contrib/vhost-user-gpu: don't raise SIGPIPE when the frontend goes away
      contrib/vhost-user-gpu: handle short reads and writes on the frontend socket
      contrib/vhost-user-gpu: report frontend send failures to the guest
      contrib/vhost-user-gpu: stop waiting for a reply on socket failure
      contrib/vhost-user-gpu: update use_modifiers before resuming
      contrib/vhost-user-gpu: recover the control queue after a stop
      hw/display/vhost-user-gpu: always reply to GET_EDID
      contrib/vhost-user-gpu: validate the GET_EDID scanout id
      docs/interop/vhost-user-gpu: fix DMABUF scanout description
      docs/interop/vhost-user-gpu: document socket lifetime
      docs/interop/vhost-user-gpu: document replies
      hw/display/vhost-user-gpu: reply to undersized requests
      hw/display/vhost-user-gpu: don't reply to a DMABUF update after a stop
      hw/display/vhost-user-gpu: keep the display socket while running
      hw/display/vhost-user-gpu: handle display socket EOF
      hw/display/vhost-user-gpu: check the scanout size
      contrib/vhost-user-gpu: validate the scanout bounds
      hw/display/vhost-user-gpu: fix the 2D scanout surface ownership
      hw/display/vhost-user-gpu: release the dmabuf on a 2D scanout
      hw/display/vhost-user-gpu: free the pending scanout surface on reset
      hw/display/vhost-user-gpu: resize the console on dmabuf scanout
      hw/display/vhost-user-gpu: honor the dmabuf scanout origin
      contrib/vhost-user-gpu: use the stride of the exported dmabuf

 MAINTAINERS                             |   1 +
 contrib/vhost-user-gpu/vhost-user-gpu.c | 354 +++++++++++++++++++++++++-------
 contrib/vhost-user-gpu/virgl.c          | 111 ++++++++--
 contrib/vhost-user-gpu/vugpu.h          |  10 +-
 docs/interop/vhost-user-gpu.rst         |  33 ++-
 hw/display/vhost-user-gpu.c             | 164 ++++++++++++---
 include/hw/virtio/virtio-gpu-scanout.h  |  34 +++
 7 files changed, 590 insertions(+), 117 deletions(-)
---
base-commit: d8d713c81edf8f2392b8010c1802ef478d6ac118
change-id: 20261112-issue-4848-d49d6bd8e7b4

Best regards,
--  
Marc-André Lureau <marcandre.lureau@redhat.com>


