Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3852B606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 15:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launix.de header.i=@launix.de header.a=rsa-sha256 header.s=default header.b=xaO3PB51
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xk0eI-0007tt-Ko; Sat, 02 Jan 2027 10:04:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <carl-philip.haensch@launix.de>)
 id 1xk00c-00087J-VB
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 09:23:03 -0500
Received: from srv05.bamsenet.de ([144.76.111.203] helo=mail1.bamsenet.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <carl-philip.haensch@launix.de>)
 id 1xk00Z-0008Tr-0x
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 09:23:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=launix.de; s=default;
 t=1798899772; bh=WEqqJh1yvCXy5D4Ude1pUm3MlOjRLMicQ4KMbPUM/xg=;
 h=Date:From:Subject:To:From;
 b=xaO3PB51TCUGDgYx+dWzjTIxQ0gbNn8z+KGa9q544DF/GRQLeIjuV5ogq2oDddWzN
 OKmOpW9oZ7HNlCthDMEpaAwg8kNq+89p7AyvC9JdgZlhoELHnLpe9vV+MtdPLDzuC6
 Ex8kzNR+p4i+25hZPzGYGBAV+xOZ47PBcszHOaACU/jbzrpRZ2A2JcMvSTBYiACGzr
 U69wd42OxwugY6XYkC8nLxcQvYRqto6zGeuOfMsDvOWuE6u0XqqZv9uf8uq+iYjvNl
 NsH0krUOgbv5ExlX4PaQiUzCUH85FaWuOYSZjzediPSOtwF6xRIXi1+WGnDYhzYTsg
 Rlnqg3fyn3NcA==
Received: from [192.168.178.108] (launix-buero [155.133.219.85])
 by mail1.bamsenet.de (Postfix) with ESMTPSA id 950DC2F5802
 for <qemu-devel@nongnu.org>; Sat,  2 Jan 2027 15:22:52 +0100 (CET)
Message-ID: <01a0f81a-d3e3-4e51-9712-334a6ce333af@launix.de>
Date: Sat, 2 Jan 2027 15:22:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: =?UTF-8?Q?Carl-Philip_H=C3=A4nsch?= <carl-philip.haensch@launix.de>
Subject: [PATCH] Fix yubikey passthrough, fix #2293
To: qemu-devel@nongnu.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=144.76.111.203;
 envelope-from=carl-philip.haensch@launix.de; helo=mail1.bamsenet.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:02:47 -0500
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch might fix #2293. It prevents the yubikey from crashing 
shortly after a authentication process started.

Tested with Firefox handshake.

Fixes: 299976b050bf ("hw/usb: Add U2F key passthru mode")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/2293
AI-used-for: code
Signed-off-by: Carl-Philip Hänsch <carli@launix.de>
---
  hw/usb/u2f-passthru.c | 8 ++++++++
  1 file changed, 8 insertions(+)

diff --git a/hw/usb/u2f-passthru.c b/hw/usb/u2f-passthru.c
index 59b5f9829d..955c6257a1 100644
--- a/hw/usb/u2f-passthru.c
+++ b/hw/usb/u2f-passthru.c
@@ -281,6 +281,14 @@ static void 
u2f_passthru_recv_from_host(U2FPassthruState *key,
       if (packet_is_init(packet)) {
          struct packet_init *packet_init = (struct packet_init *)packet;
+        /* CTAPHID_KEEPALIVE (0x80 | 0x3b) is an interim response.
+         * Keep the transaction open for the final reply on this 
channel. */
+        if (packet_init->cmd == 0xbb) {
+            key->last_transaction_time = 
qemu_clock_get_ms(QEMU_CLOCK_VIRTUAL);
+            u2f_send_to_guest(&key->base, packet);
+            return;
+        }
+
          transaction->resp_bcnt = packet_init_get_bcnt(packet_init);
          transaction->resp_size = PACKET_INIT_DATA_SIZE;


