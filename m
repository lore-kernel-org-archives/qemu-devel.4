Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492B2606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=C2oMhM10
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg9j6-0008By-Rc; Tue, 22 Dec 2026 18:57:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ij-00086a-KQ
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 18:56:43 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ig-0002gT-Iw
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 18:56:41 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-68081eb31cfso1099715d50.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 15:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797983794; x=1798588594; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Cyyz0iCB8Vf4finGyZ1Nw9rSeVGZPFvjJIRQRiM+xv0=;
 b=C2oMhM103+aXoSKlqHa0POpzvviNXFLmm3FAERGzOoImumoTO9c3ALJQg5V/9ZGNW7
 x6Mqm/jvY0GdCIP17QDtNPnptDw263H5pMB88kfkiRBA1txkuTAmAm1JZ4ZNuF68vgMd
 GyqEgyJgkUl/B9hwP+WBfpLM8hAk7pQX3IECsvBDOYlJfu5M7NwN8wO7OGblYddpZDNF
 43Jn8f130udNZMsRKrQZvCLdbFh0vQsPfyvgRJd94PJwL6a/MdWWxRAkUau2Yva8Xf4v
 qFYipa7sZOmwA+Tw+JqmkDI+SsXQlaNLKpY+jciJHaYRfbJYuA6Dntl0vqH0LlIEz7l9
 f7Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797983794; x=1798588594;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Cyyz0iCB8Vf4finGyZ1Nw9rSeVGZPFvjJIRQRiM+xv0=;
 b=VhU36MqVIIVx9TnKcGWUsg2haRpnyT4Hil3S6U9IjN7tNlDiV1HtPlWdmbIYWTr/8A
 JrMJ44SCO649b3swVozSvDKuSVDCTGxwOh9kqOZxbR1JdKgEiUZ6jyGpZgW9WA97Qdyt
 BtF4BJ+rfO7TlB+5DC3YkRlkTpoeomOCzfNnZVrf4rKc/ql20wAP9i7g6JhZGwlNwPNT
 XAcGrNMBpf7eTaj0UgxWMRBIl3g8x5xOwtcbhL90aoaNxWILx3Ut9h4WThmrtLsplI9D
 qsdP+2tHoBXbkt/QoIMR73KwbTljMkTF/IpvG6mJPMRCIlLWuzvSE0eXpHgQE9SOX10i
 R6KA==
X-Gm-Message-State: AB4q+uEJ53+FH+3JMJ27Kw98wNEgTRIY+7o+UDRkqjqlfVfjpaUhSmwH
 KX7MDaOWmM8DTKVwJeSSEjPgvO13f//+Pph7CPi8BlcHf9TaSErbhEOh6778iuSNKWo=
X-Gm-Gg: AZFdTZcERgwweX7SrII93u/G37hAn6NLJFCH9bHD0QfbdVZaJXnWJ3A6worpJLpkMDG
 s01l+m0aUpoSEYY5oJPUvFN5EDmqvMpSFj3xquLrB+qBsUcy39Fw/DvG7oiBTH0Ut/i/FM7kiSB
 qhauufhUZo3MrTXh4qlzsICxJ/FaYt8YoPQVdyjP0AiTxcJZZa/3oUu+eSOc+PMTkyJL79AIUr6
 uBXHk+nrpMVVLD4V4jPJHEN+UESWogZ7rTjTQcvlj9jEPlPuny6p0iqYOBtS/7QtRDCxvR6Mtrq
 geDjrZEcY3BhS4rqIi3rUA68s2j2Cc9rlazy0QWrkGETQOHITQFAc/GzROBj9H3hlno2A1qRp4H
 tJINQ7phU0b6XpUjp09LbvaLbn+7aFrHPsCNcj3ScLTrbzT7ws/r7nNRJZ8NdoCMpUjoA5zyIpz
 TDLo3aV1+Z4ko1o+pVU6xqz9vmAMMLWjBbSIhdH7TTFuOt76dvppzJ8eXPOK0Lpn8OHkP0qgfxt
 AUTPtv6gwi7p4mvyD6QKTPYnmYtdErLFdsDU7u9WZfG8p1NpaVyUB3zid7QvNYTvAYipqnFEdmy
 9Zr2ywrR4tVbgoVmb2eixUMgpaC7vFvxFunXizxmktwkoCs0kS2yCabVMdboaA+fNQ9Ef5ZpBxn
 7Y0IiRGAzphPoUbDKsoQKjk5K8Mh3Hg==
X-Received: by 2002:a05:690e:11c3:b0:681:f878:5c1e with SMTP id
 956f58d0204a3-6820eb7d3fbmr1133737d50.77.1797983794096; 
 Tue, 22 Dec 2026 15:56:34 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:378d:d973:2dfe:52ce])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e8949b64sm3929255d50.19.2026.12.22.15.56.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 15:56:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 8/9] docs/atlantis: Update documentation to include
 flash boot
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Portia Stephens <portias@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Hanna Reitz <hreitz@redhat.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>, 
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org, 
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Alistair Francis <alistair.francis@wdc.com>
In-Reply-To: <20261222012301.201324-9-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
 <20261222012301.201324-9-portias@oss.tenstorrent.com>
Date: Tue, 22 Dec 2026 17:56:11 -0600
Message-Id: <179798377161.625402.900421153024726806.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb129.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 11:23:00 +1000, Portia Stephens <portias@oss.tenstorrent.com> wrote:
> The Atlantis machine supports attaching a NOR flash and specifying the
> boot-mode. Update the documentation to reflect this.

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

