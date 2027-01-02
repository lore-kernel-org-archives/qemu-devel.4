Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28E6606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OupUTYPn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtDU-0005zz-5r; Sat, 02 Jan 2027 02:07:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCH-0003eI-OV
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCA-00087B-J8
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873589;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ulTCXf7PiXBGQpkHEAO+qIo5GY90RPUroU1nZC780aQ=;
 b=OupUTYPn5Q+44GSAzsGdxDfX9gTb1OG+qiJANucthsqiaNwQ3mExoSFjul4F3+SPhCJtBm
 3D8rwzcDgXXQg9qsatR/Ha1/b+idOhxEDQhGACTY+2Rq0nI7Wc3q0pjpbf6S4Z2B4hOMCA
 Vv79EX7WQfr+S3CA6DycZTF6EposSjc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-317-RVptv1hyMBGzZzi0OPdkHg-1; Sat,
 2 Jan 2027 07:06:27 +0000
X-MC-Unique: RVptv1hyMBGzZzi0OPdkHg-1
X-Mimecast-MFC-AGG-ID: RVptv1hyMBGzZzi0OPdkHg_1798873586
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8875619560A1; Sat,  2 Jan 2027 07:06:26 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D37601804707; Sat,  2 Jan 2027 07:06:25 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:33 +0400
Subject: [PATCH v10 15/26] hw/display/vhost-user-gpu: don't reply to a
 DMABUF update after a stop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-15-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1201;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=ENRr53vQNnOHoN2t2Duw/VgkWqQFqPIK4ZIzpj3tk+E=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG8iVTSgcso/QMdWfIZjea8jvZfjS2a5LXD2
 5DSIbQ45DmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvAAKCRDa6OEJdZac
 5axqD/4z7IQcLvwHl3AoQ2I22e4d1+4bdDdoAmzEgIfulzAWwjIXtBiDzTAmbw3TohNMP5iadj5
 GCMak49J67h9b/FZNj4gutbMxfFItd3MZaSAoNU9pwqNumX48OUI1+qv8Bfju7/YiDxp1Z3c4rN
 qxvbn7ZO3a9Do7XwNgHW6iONpYMZ/GBIOX7KEJTcZMKVFxKiMzMlcbQLi5WY/C3jKMsvbFWspUv
 9Ppg9JKLgiV1L/ScWWIUVNfaToSNTRdO/yPekSd7WHOKjj+TsJtu5wFBi3Wsj8QztZHLtYqbTzp
 +EWkDbTDIgf0k1FK9t3oKVyVByzoJO23lJ88jWezc8C5mSsPs8kp0zqGxHw7fw/0+01Z4ZmoRJ4
 jOJ3VV2EvsQz8Xu90Wgk7oVTHH7JDgs2fuzYEMz6KgNeruOxzPre5Wr5WmeZrP70dJ37bsuBqey
 GEiai8xk1WVosUJr9NfYri21miixSyLEokNWi+gLbmZS5cTTJobJcTA62674WBCOvxb3dG9GUC/
 yc046E35ktXqgz2kHlL6irHaHJDHr22Rm4hgVPfTQTLcT5AGOn+GA94mETWkPH+ZtzhZhoFKH5c
 YyvfGy/dhNQY64d70Mbqcj3CM5nXnJiOjLx5JIdEXu6B6rjy1ZI1R4dB6zaRgaUMgnXolozBNWD
 6ayoVdoDRiSbVEg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the display is busy, VHOST_USER_GPU_DMABUF_UPDATE sets
backend_blocked, and the reply is sent once the display is flushed.
backend_blocked is not cleared when the device stops, so if the flush
completes after a restart, the reply goes to the new socket, where the
backend does not expect it and treats it as a protocol error.

Clear backend_blocked when the device stops.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index d307dd3ea375..fcb4fe5c94ca 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -605,6 +605,8 @@ vhost_user_gpu_set_status(VirtIODevice *vdev, uint8_t val)
             qemu_chr_fe_deinit(&g->vhost_chr, true);
             g->vhost_gpu_fd = -1;
         }
+        /* a pending DMABUF_UPDATE must not go to next socket */
+        g->backend_blocked = false;
         ret = vhost_user_backend_stop(g->vhost);
         if (ret < 0) {
             return ret;

-- 
2.56.1.663.g77904e546de3


