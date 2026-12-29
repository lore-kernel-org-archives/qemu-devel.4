Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6250D606A68A
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGL/Q2s5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiZKj-00034y-Qd; Tue, 29 Dec 2026 10:41:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiZKZ-00034H-Qk
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:41:44 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiZKY-0005gi-Ap
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:41:43 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso59571755e9.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 07:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798558900; x=1799163700; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Up3Eqlw0r6AoybrOlSOyB8n56E39CeiZXf+AThXXfko=;
 b=QGL/Q2s5k3imbxl363wZGuaJefph/tJ3ka94zOifp3e1PHB49g02UA4gZUlgeyxpOn
 43NL11bjr98ahON87VDpjQ9/9fbDJRZ/OL2Bb4wDM/lkfVgyTggJANx2rNlPDykbIuer
 YxHIRJxHW9J/ZIw9mxDwDQFyiimQ7YTeCvu2t6NpKnc/ZvvCItMOPhe34OKS2NsHnNYL
 wCJ1ZeCFUFSfXGr5GOHMeLHH/elgaMU4ZbnCjXQNp7147ZNtbGTREn8Do/Ftgjs59mxp
 SjfTJe9nNvyJScH0w8vlJ5+OqEtSYQscU5xNM5FayzX35KG2VL7RHLCcKh2//X7u9fLQ
 GnfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798558900; x=1799163700;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Up3Eqlw0r6AoybrOlSOyB8n56E39CeiZXf+AThXXfko=;
 b=hkUV44p+1hN0wUlGeRCOE7rLdQESNWlou2kP7AtrUTuCmWVHti9ckUSUMtmwfWOTjM
 fgkY7cQvbdz5vZm/h1je4kcTZi801PddHyoB/wKamH8ESf2l35/N/S+B5R7j+Wi8itWm
 U7LZt6in5zwbBABbG8yVgZamKpCDXC5KTStGjrRJANdT8QM3W4+i4fplTGaofdWvmwij
 NdMw3WH0Z0Pn75VZh9rpqi73hw/9uAX8hvC9opdDHKpUS5Te4feVTz7j1Ji+qSCR0XGw
 FEsMGuOrGuzq4vNNN4gS4DnR8WhBUdsf6RrIvUCSa8l+iK+WB4RzBceVjxFYrldpMwWn
 zdFA==
X-Forwarded-Encrypted: i=1;
 AL+hErFK8wLuMWUmR3ADbd+wSYqw2R6iaaG0dUsd5DkjGDHXquhr0rTuzlSh6+1cGc7uAaj1GtGBDhddv4vL@nongnu.org
X-Gm-Message-State: AB4q+uGepmCjik6PVZcFqYufMjtAEgaMN/D5llopuic3aBFR/24/YknH
 tIpY51+9S+g5MCoZnBXaafb4PDpa7BLK8OUKLEJzkq1KLWJVi50r+fdP
X-Gm-Gg: AZFdTZek+KYYV75wzh7cvLH/mHR/UzWOHfysKK20/gSWCEQ6HRp4hH5lK/9ArPknnsE
 Z7rArvG7z9X7RphBMnYxw5GYjwzkmiSCilGZ+NfpKKjoeX1Ez9SUWPtZ+VTSCEufbQiqYcGpOfT
 I0Z9iRiINTc109AnnV30Z/6g+fRA8FLvUWTQfJF8sofbwiMmfdh2OjUclFGtgLn4FDa0mtehsC7
 rJmcqjFmJrfOHZlA0kMyb5uipSNk6DskrGepj8uY9/slTLvjv4aF2yXY5rS64uEQ5xcku+e6BzO
 KPyyFeQdWehKCwEmpAEGL0xzN7WsV1XcSJZNHp0uHNpsYUPRjk7xe8bJhFzZTBpXfZBIuyBpjrO
 tGLqL3V1LIKzR5m6h3UPEhDtlPjYjcRLCwL6AoC9faMskS7vytOKOerjocNLE/6Im2cJXHWvCMG
 fF03SUEICdKIPMy4UE4nMQnAh47gzUbo7AvMl6sJMnXB/EK+PsU5+yR95wdq2Gk4ybTBmWJLW67
 JSVO8v1eVUu6fo4xYtP6lv2AKiffc8W7qlhZQqYjJUhSmlGSQ/qOD98JIgeIJgQQ/87+UhP3MnU
 1OkRGXxBl6mZ1/JLAzWdKp1R7lhQuP4Fn6uX3OPdNYyOkV3dSB3zjx81KBglQRj1KJ8Uzy9nVeT
 oT3BDASkxxcILwWWC+C+CQsylNznBSnZyB6m7XKYEkEZWTD8pPCRDEyaoj9pfE41MDzaZ82Ewht
 DrHCZ9usy1MIP83fZwVkc=
X-Received: by 2002:a05:600d:8:b0:4bd:b2e4:9892 with SMTP id
 5b1f17b1804b1-4bdcf85ea62mr300720465e9.2.1798558899440; 
 Tue, 29 Dec 2026 07:41:39 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a02-3100-6032-d200-710d-a46a-716d-7967.310.pool.telefonica.de.
 [2a02:3100:6032:d200:710d:a46a:716d:7967])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm59150976f8f.25.2026.12.29.07.41.38
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 29 Dec 2026 07:41:38 -0800 (PST)
From: Tim Pambor <timpambor@gmail.com>
To: bogorodskiy@gmail.com
Cc: berrange@redhat.com, brad@comstyle.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com, qemu-devel@nongnu.org,
 Tim Pambor <timpambor@gmail.com>
Subject: Re: [PATCH v4 04/10] tests/qtest: unset socket timeout
Date: Tue, 29 Dec 2026 16:41:08 +0100
Message-ID: <20261229154108.89144-1-timpambor@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223145742.35177-5-bogorodskiy@gmail.com>
References: <20261223145742.35177-5-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=timpambor@gmail.com; helo=mail-wm1-x32c.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Roman Bogorodskiy wrote:
> The qtest_socket_accept() sets a timeout on a listening
> socket. FreeBSD also inherits this timeout for the accepted socket,
> which breaks some tests. Explicitly set timeout on the accepted socket
> to 0.

Tested on FreeBSD 14.2 and OpenBSD 7.7.

Tested-by: Tim Pambor <timpambor@gmail.com>

