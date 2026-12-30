Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF547606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cIAfJDG+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqdl-0001KN-Cp; Wed, 30 Dec 2026 05:10:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqdR-0000W5-T7
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqdP-0004QU-HY
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798625418;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jwfyC2vwAyDvRd8XjTQ9I8FGWTDkB9gmtsKio6pcXcU=;
 b=cIAfJDG+JkNn0Vsdc37vnd/PMFnbNFwuflIb2NHN3jCvYQAzqzBlVWtdFeZ+1IOGXOuwPh
 BAQNllKooKl02ebKuKRaToTKAgoN3t7F05EmdY20jDq/RpbJADhJG8BUuSac7rStzFj+za
 4UHa3tZkf/nGVNtfFtPX9+Syb7x1OO0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-295--eyCEm6ANeyI7edw2n1EeA-1; Wed,
 30 Dec 2026 10:10:14 +0000
X-MC-Unique: -eyCEm6ANeyI7edw2n1EeA-1
X-Mimecast-MFC-AGG-ID: -eyCEm6ANeyI7edw2n1EeA_1798625413
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id ABB831800476; Wed, 30 Dec 2026 10:10:13 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 00D7E195608C; Wed, 30 Dec 2026 10:10:12 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:09:04 +0400
Subject: [PATCH v9 21/25] hw/display/vhost-user-gpu: release the dmabuf on
 a 2D scanout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-issue-4848-v9-21-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1194;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=2YHjIBbcD//oljDlzSpC8clPyfPbvgG+fbDJHMj/3sI=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg82STNFVoGmliDCC8iCk5dSdaTi/hYVF5l/
 E/SNGUOYj6JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYPAAKCRDa6OEJdZac
 5Z9pD/9sUYlXqYzSlDk/ho7dkivCiqa1ojLj5Z7xtR6kZq+3cSTaFi9fwGOHIN7H8CFUsToqo7k
 mMBpLoVhpOMeUSGiuvrqwiCivzCtqRZ/7gbeYnqaPsXtffDeSL8dj2BV5LtbuxnZdpD3cdS4Ucs
 wGWAQUBc0zw0r0Dor3YF4HbhjQuTwnj5iaC2C4dd+qaYB4ZEnOomzKpWe6kJhJFHOmRCG4Qd0KU
 RQS9/ZPj7oXWIAOSLIByBrlD3H6WtuOrPrOXDntlrXp8V4lmy2wQNBp28I5oW8HDZupy5g9Ji+U
 1APqU7HTtUPUFdqWZuScpBqsxSpohPPL7P9H2GkcHuK6Wyfc1NA9pPkkkIRv+m3uL3pz4Hw+VAm
 SqfsDKENQCBdX5W9vtDJswe6fGN8E/88U6qYjMBHyPdSyUxzt92FaPy8sC+eJp0VVejExxPcrq/
 d2VaXws5S25nAXTecvDhmAcWD0AjxuX8ZVaOo80X66FS68j7voHs3r/V2CkYtD97jTRmKhlWTyG
 WbEjUy/pacZFRjcvwK2ZsX0fY1bd77irIMEeGi7jTw4dfFf+0mzFOebF7QxdDTjJDz6Z+R2Gzy6
 1CgeXNpRxeU91MFdJ4VK3cDSUHqyh40MpWbYnCJyV5oc3yeOwG49n5jSKVMEXqTPYYRmwwd5HKm
 Lw/eSKavJkWqaOA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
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

The dmabuf of a scanout is only released by the next
VHOST_USER_GPU_DMABUF_SCANOUT. When the scanout switches to 2D with
VHOST_USER_GPU_SCANOUT, the previous dmabuf stays in g->dmabuf[], still
installed on the console, until a later dmabuf scanout, if any.

Release it when the 2D scanout is set.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 5cf8dda682ee..8248bec1e217 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -297,6 +297,11 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         s = &g->parent_obj.scanout[m->scanout_id];
         con = s->con;
 
+        if (g->dmabuf[m->scanout_id]) {
+            qemu_console_gl_release_dmabuf(con, g->dmabuf[m->scanout_id]);
+            g_clear_pointer(&g->dmabuf[m->scanout_id], qemu_dmabuf_free);
+        }
+
         vhost_user_gpu_clear_scanout_ds(s);
 
         if (m->width == 0) {

-- 
2.56.1.663.g77904e546de3


