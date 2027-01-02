Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A8C606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DfMHNx9n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtC1-0003Y6-Bu; Sat, 02 Jan 2027 02:06:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtBn-0003TG-IJ
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtBl-0006On-95
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873564;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4YD1rhEX7MAviFMVd+EZlDWzl5yfnKYz2KkihgOOBOg=;
 b=DfMHNx9nLfYigxrb6iJFyJG19s68eKH81tM8cHb5fo5hLz95TEiOj1RflKOueMFrm4NCDr
 Z5MLouqwgXQMwUt+yFGeKd+0qWiCt34BMfSEDLJx6ix+WkYCcfNH/bT1n7js9QQzw7x0PI
 ZZucFmhEW/goHj3MfALb7sksRI5xKcM=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-306-IIw0Iu6_N9C69lLV8smKIA-1; Sat,
 2 Jan 2027 07:06:02 +0000
X-MC-Unique: IIw0Iu6_N9C69lLV8smKIA-1
X-Mimecast-MFC-AGG-ID: IIw0Iu6_N9C69lLV8smKIA_1798873561
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2156F195608D; Sat,  2 Jan 2027 07:06:01 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id F0DE918005BA; Sat,  2 Jan 2027 07:05:59 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:25 +0400
Subject: [PATCH v10 07/26] contrib/vhost-user-gpu: update use_modifiers
 before resuming
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-7-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1431;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=zqkuWfWhiKxfcrNTgUENoYXLdqnAv7UbpON21OP3uFc=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG8dXevPAP54JGa6mrH+Tibyr4eZcNhRV2ol
 AN++aZHOSmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvAAKCRDa6OEJdZac
 5VPaD/4iTqRaaNgUf68bejlyyCW7Ge5hxLULRwFe53Z9LuiQG4/i2Vog5QK9TpHbIxIC3GpbZYd
 2ofjrJSwne5zTLAmKHT8JZApK7E3RlUD7skn3vqxc5Bg6jAsHWvE/5zwQ14nWk8NUEDNsv2jQja
 NyIsc1eUdaecZsCJM9XstOUCFDV5FzIP8+SA4XZ6HHvB1ZyOMdlQw5fe0QAT9FyUTsDdbxB+cFN
 UZfGVjMktn38HDpAAwFRRCgZ1ovQPZowaJRQ79CcbfZvNkYdzTpLFJTVFLNnkYwScTE8ZokU13q
 VplUfKKVsbHM2HyeqRLW/h9SqcvwkRnN5FbE1wPuDm9i6HDIcsiSs45aYIFzMQaKNIFU5NGO8K5
 vD/XRaXn9q9yqL/1/gzseMkDq0wZgILmV4ym7Jvr98l5N/hhnEMIwJchuo3/tap4aj01Id2h9VT
 qKVRbGqRhDL6lPsNfjVJiD9wWtyn/pC7JBFoD/cBg00bNWEm9jM8MCtryhSuI6Youzm06dyjgvm
 s5N45mniWGFmyX1OyBGow1CYTp257n4btjIBtPANbfwP+QPhWkLrB1cmNu+jAHWU3rjiPOIoWAg
 Dj9YLHysSnFYc0M8XmRq/XrQtKrPFFgMJxoelgR7qBe1ehBaw8JXnSyh1cpgnAX42kW19WMTQHT
 TmxRiWfuufjQb3Q==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

protocol_features_cb() resumes the control queue before recording the
negotiated protocol features. A SET_SCANOUT queued while the new socket
is being set up can therefore use the previous socket's use_modifiers
value and send DMABUF_SCANOUT2 even though the frontend did not
negotiate DMABUF2.

Update use_modifiers before resuming the control queue.

Reported-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 contrib/vhost-user-gpu/vhost-user-gpu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
index 79f2bbb5c938..eae8b3c53566 100644
--- a/contrib/vhost-user-gpu/vhost-user-gpu.c
+++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
@@ -1220,7 +1220,6 @@ protocol_features_cb(gint fd, GIOCondition condition, gpointer user_data)
     vg_send_msg(g, &msg, -1);
 
     vg_wait_cancel(g, false);
-    vg_ctrl_resume(g);
 
     if (g->edid_inited && !(protocol_features & protocol_edid)) {
         g_printerr("EDID feature set by the frontend but it does not support "
@@ -1230,6 +1229,8 @@ protocol_features_cb(gint fd, GIOCondition condition, gpointer user_data)
 
     g->use_modifiers = !!(protocol_features & protocol_dmabuf2);
 
+    vg_ctrl_resume(g);
+
     return G_SOURCE_REMOVE;
 }
 

-- 
2.56.1.663.g77904e546de3


