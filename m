Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A91606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DFUmSKql
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtCF-0003bV-Q2; Sat, 02 Jan 2027 02:06:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtBy-0003Ue-HH
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtBw-00075K-SH
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873575;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=EFeMtNPDx6/ByyKTsU6tKKYZR5fDggHl8AQZR7l+Ues=;
 b=DFUmSKqlLkhk89Ye2pKBX66hRI+xJlXqo41RJYN1nsLVvJp0DeCaujZ1BLUIuJf5XtzX0P
 GvaGV5Gwydx7ZDCH0Jmiz9+pG7+8boeUWLZQYIWwFFJwdkZ/0BKGCsIe7dyFW3SUPx5rbr
 vi+l5H6GmVHRJBrJdkerF3uj88HS+Yw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-230-hB0yIPtcM9GMaMD7ylfoLw-1; Sat,
 2 Jan 2027 07:06:12 +0000
X-MC-Unique: hB0yIPtcM9GMaMD7ylfoLw-1
X-Mimecast-MFC-AGG-ID: hB0yIPtcM9GMaMD7ylfoLw_1798873571
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4794C180044F; Sat,  2 Jan 2027 07:06:11 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 25798180470B; Sat,  2 Jan 2027 07:06:09 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:28 +0400
Subject: [PATCH v10 10/26] contrib/vhost-user-gpu: validate the GET_EDID
 scanout id
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-10-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1227;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=Bum58sWvC4s5QRBZXJVwVeS91h0lpSvi5KEhBKJh71Y=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG8gNABCMXP0BE9ICOUevtmxCkaJs8LYqSr1
 7NQboNzDIuJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvAAKCRDa6OEJdZac
 5UizD/9twRXVQ9PpiUHX1HKRmp2X6aJP1tajRjlbRNLVBmnFgcj/Wt0aTMElcjoB4iyCv4jxrUc
 HbXuCWtHA8Vp7xBYHcvHEzLWKVWLsz3mgkCYzrNHWnuj6q7PisiUsfDB62dhdzLzVHfnhKvpG96
 +8Z3D9CHfis25mbH2tB6j/ZJ9zX8PNWdv9fCoURTxIUTZ33gkFIGSxNxdqkU4wDXuRiMDtEL0OZ
 +t7xT9bg63vcj5VYnQj81PzmElGZHSSzDQW0VJbNXqEfLZrc++hyqVIaxP26Dp2jYyaMdQCSGBc
 vP0/2O/7B3GIff23jFB5VXv3zNYudrF7ssuXDxuK5qiV1LNxrmk5FGFfQpDGDhrVmW/kaglX/GE
 9zO1HLEmvCM/6eUIO9Jb760RFk34ikHuaPn6k78RCL1lUAMq694qQ/ss9D2eqQSRjEkZd+Ex9Zz
 y+6iYi7mD3kkY+g/WyKbwa5wxg1Vs71P0cvJLHsWEhkhJkUgq6AQb61TKxmSU7qo0cxPMevW1QD
 9VvTwa8XxTGkVIMqrdb/n9L6wOQoVzBYEgFGMEnnh6frKhHFpdiYVBUZUNvs9z2pwhgZIOSCknO
 B+O7oh57gEfFRHPtrlyw4QUY+2/G3WvoQgexy+5XUquAY9Cn/kG1EmQwOrQudGV4JD4DbUTwsgq
 KjddgzQnBnN69Jw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The guest scanout id was forwarded to the front-end unchecked, and a
front-end that does not reply to an invalid id stalls the control queue.
Reject it with VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER before sending the
request, like set_scanout does with VIRTIO_GPU_MAX_SCANOUTS.

Fixes: c06444261e20 ("contrib/vhost-user-gpu: implement get_edid feature")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index dbc558cfeead..770ff3bfcfbe 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -481,6 +481,11 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
     VUGPU_FILL_CMD(get_edid);
     virtio_gpu_bswap_32(&get_edid, sizeof(get_edid));
 
+    if (get_edid.scanout >= VIRTIO_GPU_MAX_SCANOUTS) {
+        cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
+        return;
+    }
+
     VhostUserGpuMsg msg = {
         .request = VHOST_USER_GPU_GET_EDID,
         .size = sizeof(VhostUserGpuEdidRequest),

-- 
2.56.1.663.g77904e546de3


