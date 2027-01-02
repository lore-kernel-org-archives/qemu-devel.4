Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA20606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZDcpWhq6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtCo-00042R-T1; Sat, 02 Jan 2027 02:07:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtC6-0003bS-Ek
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtC4-0007hc-5o
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873583;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=AGOG33AjQ/Dclj+UqaL7N6E7q+LyotDwj38KChpWaos=;
 b=ZDcpWhq6AhgRxd5cCThDI67TeqGemtXvVvrshM4XQWxfclE+8IxZwUBp8mLMNtuZBQukAd
 kfe7EwCRWfRklS3RMAUselBGV/8YY18D4/U28ihvIS36r+oKLDdqB6wwUVxEJp9qm/1Qsf
 J/bGNcHu3KhU/hxENHrMR6x4v0AoNFs=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-437-Gj1hnXgnMvKxyVzgAOBzmQ-1; Sat,
 2 Jan 2027 07:06:19 +0000
X-MC-Unique: Gj1hnXgnMvKxyVzgAOBzmQ-1
X-Mimecast-MFC-AGG-ID: Gj1hnXgnMvKxyVzgAOBzmQ_1798873578
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D0656195608C; Sat,  2 Jan 2027 07:06:17 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 205F21956086; Sat,  2 Jan 2027 07:06:16 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:30 +0400
Subject: [PATCH v10 12/26] docs/interop/vhost-user-gpu: document socket
 lifetime
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-12-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1645;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=SN8hu6zxAHW0YkTM3OeUPEmIF85zLwI7qO5vT08TL60=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG8MNUjwGRHqdSFtdH9FPjF5FheQa5T/JdAF
 FWvdPKVyWCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvAAKCRDa6OEJdZac
 5fWyEACcWMhtu6mcft8rEaRQpYjzKT+njoYwyFQ+h2pcfqjitlZ0EQUChOwNwuZuYrMypEbddTo
 EhklUobMmI0DZ/JC1f4yTONC5IiB2Bmr/5Y/Uj+W5a6fEaoOt9nBB/nlBH4jNNDlOT/5UJqTZ2I
 sNhnRjBNB5p7RowLGFEYfRvn8cg0nMNBhiPE114l90QMv4JoIfspcKkL1X5cMNhUvzPNsC1oT2W
 tIPpIcFztr/cfOgo4ub2pONeY/Pk1qJf/bR4CwvsNdT7Q7KIdQcvS9PB3um5BURIpcwDV6HCu3D
 /XAJg7pHMI8COnYc5GKqkn3b6rZlR8L3DTZ2/2g5j3lYmauqWPkKXk9N7rTpVYVlfvfEesYjl3p
 38MoPl2rsQmEl9go26moRoPP5QXhyYuN+DsJvADBBpdbIheH7GH97CG/rmvyg2cak1BWV1uPJ29
 C3D8wicIS1fgCIyr6e/2ujGIVfJAOYQbKOFZx5m9xRTwYupW32LlxL5HaC+Ofb1igtau72FMZoS
 XSGwrtLp29L7zhW0LgkDssJLq6PIfe6GmpR/SsIVztoCUXCvayEju5vzfqGtyPBy+/L4oHhfsvN
 0LYpWmcgeA4rtoMwZdDUwmht0AH64b05IXuoHa6zL78eKoxtQM/uuTIaBBrkPClVdzU/Kw+KrS8
 8NaJH0VZKTMWlbg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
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

The protocol does not say whether VHOST_USER_GPU_SET_SOCKET may be sent
more than once, nor what happens to outstanding replies when the device
stops. QEMU sends a new socket on each device start, and a front-end
may also keep the socket across a restart, so the back-end has to
replace the socket and discard stale replies.

Document both cases.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 6e65a1b78741..ac4dc6c59c9f 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -187,6 +187,23 @@ New messages and communication changes are negotiated thanks to the
 Communication
 =============
 
+Socket lifetime
+---------------
+
+The front-end may send ``VHOST_USER_GPU_SET_SOCKET`` more than once,
+for example on each device start. The back-end must then stop using the
+previous socket, including any reply it was waiting for.
+
+A new socket resets the protocol state: no protocol feature is
+enabled. The back-end must negotiate the protocol features again on
+the new socket.
+
+When the device is stopped, the front-end may close its end of the
+socket or keep it for the next start. If it keeps it, replies to
+requests sent before the stop may still arrive after it. The back-end
+must consume and discard replies to requests it abandoned, so they are
+not taken for the replies to later requests.
+
 Message types
 -------------
 

-- 
2.56.1.663.g77904e546de3


