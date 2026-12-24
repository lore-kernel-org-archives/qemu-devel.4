Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61513606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMJ2uqZq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgZFp-0004MC-JW; Wed, 23 Dec 2026 22:12:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZFC-0004FL-2w
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:11:54 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZF8-0007dH-4V
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:11:53 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4ecce8cff9aso1707181f8f.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798081908; x=1798686708; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9foo+9wnPC4Vvxk7HWGmWIsNaYECm3bdTcGxyTtEDO0=;
 b=HMJ2uqZqkJAOBcSqO7XW//kMrdl1zwHVoCfQrItydeRYHu7qFD8C6D0DpxLM9HYoou
 PA4E+xjUhuQC4scyF7qWhc9V3uaefTzS9Rbrw5wPzZPPXAjjhtyw3ni1jF3i+dONIBs4
 +LOo71RClNdOrsS9b/R8BWvJpK1V7gI08mj8OXjqBHh97y4B8g7n30a+9vSW2VpuBxa3
 GbeT1S/aJfHeXh6NhGz+23vhXaLyRpkMf7LAiv+FHOcWT4R45XWXn7t6pX9K22y8qr+i
 s3pP1JHzvicSFybHvxMD9HRWpqzH7u++HOCjKzZvL9Prq9B8EBybht5eRnvYC+kA9HhR
 Zj/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798081908; x=1798686708;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9foo+9wnPC4Vvxk7HWGmWIsNaYECm3bdTcGxyTtEDO0=;
 b=it4DQ2Py5KI5aPiX2AnCQj8ZAJiYKkjsmmrKrjC8r/3L824Mlnv2w+S1u+U+jpBOj+
 kO8IUTDxBlOSnrjf/QLTqCOgS9pnwNkl8cYW4+fU7pcro6v4lcsKY/JASortV8gQdDA0
 uJ/s2OovQ80Xa1q8IfbewDKE63SiVBgZv5Iyzs5vgvHz3abUX6i7dBGo/EVVoLNOjQA2
 WViVWH1sirbNOCMIq17AiE9InBYSaSaZz2livWHdWK9X7yv2m+qoo5GyoEZZej/AM3LL
 w58e1oxOJkdy3WOqXINzQH97BqA1lM2RwwsQlrNjim28R0gc6itdU9D9KQXluF9poC7t
 yUHg==
X-Gm-Message-State: AB4q+uGU2F++BW6iaQF2b2OIZVvOIVwrsx+VU3Kko2ATLeZANeLejoux
 7RZVF1pK7Nd5j2HxiAbn/PR3lsj8OdZll+6CjcHVv60t/fqkPpsBdCRjnJ3w4ev/3RC5ug==
X-Gm-Gg: AZFdTZc8sSRerj6fNscm4s52cQyRaLQzfww8kpgM1uKu8uUvZBx8wa+G0KNS9gMPPlB
 XUybEk2epb6zTqo9a1Q/ljZdQWpgbFxzhZ9qWAdschEo52DE+qDlsKWglqdawTmqm1k0A5P4JN9
 AV02/aV6yucSlfv1Uj7/M+ybvjTza6oPzWJro/iVvA3807A6oJf4jPWMkEJRXW1W/elr3jftXMS
 zpS9nJDwAfsjPKepWJ1ytineJ+f3gSJUUkSnYv/S6OLP35f/UEpMQmudyuoR3i0raCQCXYbp5js
 3iKS+l4eXHpeueJPLV3MDupTC8XrFzM6xeXYXFNRfcigZbJrLy1OvyWc0E1tpqfH9BxN1PsS1DA
 SRXiEPZovsB3nAbf2qtumgOYZyd8VCbCQHnjXVA/N2HlnYppKj8lE3f9jZFzQydAnRfDXwt9mdf
 Ow7Mv36o2BWi80UMbo50iW7n2vyQt+RJTZHsk6RRWEyTgYGea6RP/oucbdQVCjzm9aLC0ux2Lbp
 Sq2mHM6RYykWvGqNnyDYn1TVfDylglXTKjismFEUFzlrE00mh2y3Dd+rD6LdzpWFsQNqiu9Geu4
 iN1r65ewnmksUw89PpxBJIez5eZOHDEA42UeuDROUcFUpdgJUWT3ROFcMaQYRCTCK8L25dW8Nj9
 FAhi70cZgQo3bepFKQyB4
X-Received: by 2002:a05:600c:3042:b0:4bd:9cbc:bd0 with SMTP id
 5b1f17b1804b1-4bdcf8b0c09mr85182695e9.19.1798081908254; 
 Wed, 23 Dec 2026 19:11:48 -0800 (PST)
Received: from thinkpad-t470s.. (93-138-233-189.adsl.net.t-com.hr.
 [93.138.233.189]) by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm34503511f8f.23.2026.12.23.19.11.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 19:11:46 -0800 (PST)
From: Ruslan Ruslichenko <ruslichenko.r@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, artem_mygaiev@epam.com, volodymyr_babchuk@epam.com,
 alex.bennee@linaro.org, peter.maydell@linaro.org,
 francisco.iglesias@amd.com, edgar.iglesias@gmail.com, berrange@redhat.com,
 eugene@nuvacore.ai, Ruslan_Ruslichenko@epam.com,
 takahiro.nakata.wr@renesas.com, itai.handler@gmail.com,
 philmd@oss.qualcomm.com, mburton@qti.qualcomm.com,
 clement.mathieu--drif@bull.com, pbonzini@redhat.com,
 "Edgar E . Iglesias" <edgar.iglesias@amd.com>
Subject: [PATCH v3 05/15] hw/core: Implement Remote Port irq and sync helpers
Date: Thu, 24 Dec 2026 04:11:10 +0100
Message-ID: <20261224031120.1124583-6-ruslichenko.r@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
References: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=ruslichenko.r@gmail.com; helo=mail-wr1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>

The patch add support for encoding and decoding of following
commands:

- RP_CMD_interrupt: propagate gpio and interrupt lines changes
to external peers
- RP_CMD_sync: support for synchronization between QEMU and the
remote model

Signed-off-by: Edgar E. Iglesias <edgar.iglesias@amd.com>
Signed-off-by: Takahiro Nakata <takahiro.nakata.wr@renesas.com>
Signed-off-by: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>
---
 hw/core/remote-port-proto.c         | 58 +++++++++++++++++++++++++++++
 include/hw/core/remote-port-proto.h | 19 ++++++++++
 2 files changed, 77 insertions(+)

diff --git a/hw/core/remote-port-proto.c b/hw/core/remote-port-proto.c
index 270a6d8bbb..9ebf6e235c 100644
--- a/hw/core/remote-port-proto.c
+++ b/hw/core/remote-port-proto.c
@@ -130,6 +130,17 @@ int rp_decode_payload(struct rp_pkt *pkt)
         }
         pkt->busaccess.master_id = master_id;
         break;
+    case RP_CMD_interrupt:
+        pkt->interrupt.timestamp = be64_to_cpu(pkt->interrupt.timestamp);
+        pkt->interrupt.vector = be64_to_cpu(pkt->interrupt.vector);
+        pkt->interrupt.line = be32_to_cpu(pkt->interrupt.line);
+        pkt->interrupt.val = pkt->interrupt.val;
+        used += pkt->hdr.len;
+        break;
+    case RP_CMD_sync:
+        pkt->sync.timestamp = be64_to_cpu(pkt->interrupt.timestamp);
+        used += pkt->hdr.len;
+        break;
     default:
         break;
     }
@@ -293,6 +304,53 @@ size_t rp_encode_busaccess(struct rp_peer_state *peer,
     return sizeof *pkt + ret_size;
 }
 
+size_t rp_encode_interrupt_f(uint32_t id, uint32_t dev,
+                             struct rp_pkt_interrupt *pkt,
+                             int64_t clk,
+                             uint32_t line, uint64_t vector, uint8_t val,
+                             uint32_t flags)
+{
+    rp_encode_hdr(&pkt->hdr, RP_CMD_interrupt, id, dev,
+                  sizeof *pkt - sizeof pkt->hdr, flags);
+    pkt->timestamp = cpu_to_be64(clk);
+    pkt->vector = cpu_to_be64(vector);
+    pkt->line = cpu_to_be32(line);
+    pkt->val = val;
+    return sizeof *pkt;
+}
+
+size_t rp_encode_interrupt(uint32_t id, uint32_t dev,
+                           struct rp_pkt_interrupt *pkt,
+                           int64_t clk,
+                           uint32_t line, uint64_t vector, uint8_t val)
+{
+    return rp_encode_interrupt_f(id, dev, pkt, clk, line, vector, val, 0);
+}
+
+static size_t rp_encode_sync_common(uint32_t id, uint32_t dev,
+                                    struct rp_pkt_sync *pkt,
+                                    int64_t clk, uint32_t flags)
+{
+    rp_encode_hdr(&pkt->hdr, RP_CMD_sync, id, dev,
+                  sizeof *pkt - sizeof pkt->hdr, flags);
+    pkt->timestamp = cpu_to_be64(clk);
+    return sizeof *pkt;
+}
+
+size_t rp_encode_sync(uint32_t id, uint32_t dev,
+                      struct rp_pkt_sync *pkt,
+                      int64_t clk)
+{
+    return rp_encode_sync_common(id, dev, pkt, clk, 0);
+}
+
+size_t rp_encode_sync_resp(uint32_t id, uint32_t dev,
+                           struct rp_pkt_sync *pkt,
+                           int64_t clk)
+{
+    return rp_encode_sync_common(id, dev, pkt, clk, RP_PKT_FLAGS_response);
+}
+
 void rp_process_caps(struct rp_peer_state *peer,
                      void *caps, size_t caps_len)
 {
diff --git a/include/hw/core/remote-port-proto.h b/include/hw/core/remote-port-proto.h
index 029652a03d..99f044fcb8 100644
--- a/include/hw/core/remote-port-proto.h
+++ b/include/hw/core/remote-port-proto.h
@@ -442,6 +442,25 @@ size_t rp_encode_busaccess(struct rp_peer_state *peer,
                            struct rp_pkt_busaccess_ext_base *pkt,
                            struct rp_encode_busaccess_in *in);
 
+size_t rp_encode_interrupt_f(uint32_t id, uint32_t dev,
+                             struct rp_pkt_interrupt *pkt,
+                             int64_t clk,
+                             uint32_t line, uint64_t vector, uint8_t val,
+                             uint32_t flags);
+
+size_t rp_encode_interrupt(uint32_t id, uint32_t dev,
+                           struct rp_pkt_interrupt *pkt,
+                           int64_t clk,
+                           uint32_t line, uint64_t vector, uint8_t val);
+
+size_t rp_encode_sync(uint32_t id, uint32_t dev,
+                      struct rp_pkt_sync *pkt,
+                      int64_t clk);
+
+size_t rp_encode_sync_resp(uint32_t id, uint32_t dev,
+                           struct rp_pkt_sync *pkt,
+                           int64_t clk);
+
 void rp_process_caps(struct rp_peer_state *peer,
                      void *caps, size_t caps_len);
 
-- 
2.43.0


