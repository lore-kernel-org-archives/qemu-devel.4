Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D72C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 09:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIVZk+/Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfwNL-00085M-4w; Tue, 22 Dec 2026 04:41:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xfwNJ-00084j-Oo
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 04:41:41 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xfwNI-0003fT-5S
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 04:41:41 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38ab8092b33so976096eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 01:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797932498; x=1798537298; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UbVQAJaBQ5HO2YW2gCurh6K7aLoN2DY7bp+ddmOgTxQ=;
 b=kIVZk+/ZJsNgMGmu5vh7nIlVY6W9fv5Txn8cdh6z3LuAWp37rfFqktuUCtK8JuE4b2
 75A3CGrxJhtgEexbGlwOtfrET846+24QOVLF+yBwmV5K/YifRtmQohpCKvQ3TsDc2X3l
 tkqN9yi6HQAJa09m5TJKX20dc+al2JsGnF+pSyh47OnlAgNdLYVeuDnTvBLq0A/vY7BV
 kP7+SsDuQIPDx1i8XcYRwKPaM/TMyQJbEbBjQDaNIwEL5odpt4jsfFhlBzRUX8msBvi3
 SKSp0geGonKFaK0uzTByxHPXVTvaMniZb52e0cB5NYgST14vSurJ8g7lEUrxciWrbPr1
 TJqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797932498; x=1798537298;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UbVQAJaBQ5HO2YW2gCurh6K7aLoN2DY7bp+ddmOgTxQ=;
 b=LG12/Q0J6qAgMRBx+63cgOXAd2Ti5Ta6RB3qrgt5rF5A2bVE7FrUzeR69Hjk8gHWRD
 /VM5HU/LNDfUNdx18R5QZ05wLwvIDWI9ocYHptHVyAO/DDU9QokQ/C/V+XYgsSUAGiZN
 oKf3UDOFD5T/m0OLxZqTIrgOAmej2ssR2wpNLp5cq7A2HAfsr96SEhyJIiKBnXXHad3V
 Bm7J9Tt4BhaSNlAsn4mfIO5ZXCDAtB+HXuGDDr9J+UlZe1FxXk5eFDr1f1v3fSn8Wsqh
 YT8PsNr0XfvwnpBVaEW9eJqA7xIeYG4w3kyL9q6N8knlBWOlgizZZTRXGE6r7BL91mwG
 J49g==
X-Gm-Message-State: AB4q+uHkmSMDLhxJuQMEzx6GvU2eKra6u8dJoYicyiwkRiv1uxf0uSI/
 BEgShs7Udy+CQZFcf7UOPrcOUmfHKKFWFO7WdjKaIp7WzOhN3WsChCplOBXxNQ==
X-Gm-Gg: AZFdTZe/fnMSJ60k5HcaJz1D/an7ouEqcM6Lr226LGZ2ZdEyUbJRwvsCuUDVYY3d8/l
 3aOq7baV/5ctqJNMlw6czbDG31DPW30NxDiRk2j1cB+7rj/dx1O+Vsm4fnnB80T41fpIKUx6GCG
 8UE6ZBDoo4VTwb/fegIypVqtPnvhP0eOCXw/5wn+ULcFUE/Z9eBlUHwiossdUpPE/sOaweed2LG
 cL/L/NWnYG754UlloW6BcekF9eJHbhqa9qkdXdS6ncFaz7hVtg7ywJSXPkNEj43Ialu9m/n65+J
 I3lOCY0QBs6h3aJjgsHrdFS/Jz883hCTjx3EGqJZIG7ciTkPHdqnU2Z9quR7bu/xtHBXp8eUSwb
 D/oKtCa7GPVfoDYGMB7wG0UVWKwV+Xi+GyFVLwtCh7Dam2Z3JqMnhisllASEH2ndyn7G2igu9sM
 kJlVltnR+nwnxx2NUNFGnEBlBqauBsSmWryLDOhGF5YN3U7+GH+R7h+zCt1IxSC0HbpV2e/Cz/z
 TgOBsrk/sPSPN98wf3LEpuLtIrBWMD8vhneIM9qDW1n4IXLQtxNJ8mrNR59/6ek1R2R5nWubVdY
 uK5WEm1kJ5vey93AYQ2Itn5TLpjqZwVboa0t5nmcxNqOfap9PU5g0kYVKmHiTCw1naOOYSfFD2Z
 70W4dBEM=
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id
 5a478bee46e88-38b181e771cmr2289665eec.2.1797932498303; 
 Tue, 22 Dec 2026 01:41:38 -0800 (PST)
Received: from [127.0.1.1] ([211.226.54.223]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a337b35sm34524214eec.12.2026.12.22.01.41.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 01:41:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/9] hw/ufs: Add Spacemit K3 UFS controller
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261221-spacemit_k3-v3-2-aa515cbd887b@oss.tenstorrent.com>
References: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
 <20261221-spacemit_k3-v3-2-aa515cbd887b@oss.tenstorrent.com>
Date: Tue, 22 Dec 2026 18:41:24 +0900
Message-Id: <179793248493.1124038.17246420043491610128.b4-review@b4>
X-Mailer: b4 0.17-dev
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=jeuk20.kim@gmail.com; helo=mail-dy1-x1335.google.com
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
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 16:09:34 -0600, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com> wrote:
> Implement a UFS controller for Spacemit K3 that is built on top of the
> existing sysbus-ufs controller. The K3 has a standard UFS controller
> with a vendor region with PHY registers overlayed at 0x1b00 within the
> sysbus-ufs device's standard register region.

Acked-by: Jeuk Kim <jeuk20.kim@samsung.com>

-- 
Jeuk Kim <jeuk20.kim@samsung.com>

