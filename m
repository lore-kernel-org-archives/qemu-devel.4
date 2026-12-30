Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9FF606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mS3GSTwR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xivFy-0006p8-Q1; Wed, 30 Dec 2026 10:06:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wahidzk0091@gmail.com>)
 id 1xivFj-0006o2-Uw
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 10:06:16 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wahidzk0091@gmail.com>)
 id 1xivFi-0000Od-Dw
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 10:06:11 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b9515fb1b8so4523608a91.3
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 07:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798643168; x=1799247968; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UBEDbTxSvh2G0dcpQRT21eM4O5RZovajZzCagblPOGM=;
 b=mS3GSTwRxzXeLK3yzFYyhFSSbXTWaN2Iy3uXCfdI3CPCRh4mufT2LnFul9EdejURqw
 4h5dSW9xMKYVH1/nhYRD65vw7g3Rlo2IlseJzL0kZsYa4Xl/8jC/9ssvPCml4gyz3SI7
 5o+AaVELUKqUwma/CFhJKY+LV//51M1+9WoYrkdM6rOkUdJc0ly4uuGrrLKSZS5qqeSW
 IPcz5Z43q+FRMAsrLS2qXiO+ATs1iEui/0VJVU/SpYpOXhfeCgPixfjbEqX7Tz4MUjaM
 pXlIVQjiM5N2r2C25YPNjk5LTCBAK5eGfWw4jKpZMYxl3vh9PfsS7wZok4b4nW85uvBD
 OUrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798643168; x=1799247968;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UBEDbTxSvh2G0dcpQRT21eM4O5RZovajZzCagblPOGM=;
 b=G62+liM0XdOMh7x6ufm7Kty8XwbXEvbtfGAHLBwucKnFzbtSmdldzu91b8/mU61xB3
 2dA+gf8FDq8pda76xFaTsFoU5mzTfj3Qk73bDpyRbnkqZ5JiJAdGtCYYb/U0x7NOeKF4
 CAoiuSVOIi+9nvFfsZ08pDg5ybCJIr5pdYYEzNfOU8MmJpYRepCDrnjHwjrEYkcXe3jc
 oOL44cQ7pg2K0aqG5XhxMFTtA9tZmjUP5KFrgtyCYOBfbSOKbG8i7cVOkwYDcfPr9Vgs
 Ybkmp8Q8lNaoq5sS+97esNcZfHCyVXm/EaqIgfywcR2ABaOdlksM79B4bNNLrs76v6Ic
 Q/NQ==
X-Gm-Message-State: AB4q+uEyT+MiAqmB0cIrhcj2MQHFt13eLY/L6HOAA9GQ2H0ojCEPlz6m
 oRklfsMthDT0a/Q6bCEEuVMOw9RKbaPeuCVt4k63TvwfDpKZgtCN2asidMXuln5BLbA=
X-Gm-Gg: AZFdTZfnN6wqqNrXEyu7poB0K2juPdtTWjEpHBGgZ64HxLUE3LxqNSwxzQ5hlvoN14U
 wVdTxBF4dRkzl5bGQJiwAwXqSnweXHYOxOpS6gF8ldlJjGab/Iw3FcxUtAmE5hXNy4c1dq1OD95
 vvi9if+rlfnWHZv/tng9yVrSGH0TUFDEUjNgnLFcNuZuf0ZSbuAsVw+VhXsxoHcxrwlnJWesHdD
 nSMs1T5ya0sPgi9gft4nrw+QGpeufpGbGAbCZEk3JbDKiFFXKC97PJz2hPEZYAdgA9SN0oMvULG
 IEBbR4LYr3MzOWNiTp9Gl7YdPUlh3ztb8ixhucp9cIf4gpgGPXWdMt4mBpTvlZha67PEiMjOh2b
 T4U6+djwbWxdLcnQ0JVsE3mTwcX1vx8DG/9fKfVtwY131dNq/HC3uP9ENugjyKVqtWUKf8JJ32v
 gzEHwmBS5KpqMBAk8fKAxKU8hnwnCMDvdTgcD5c9Z8R+YVLGCiFg529LH4q3O8SnXpOowYVqGB+
 ES4rsHBXo3Tkfk5Jli0hETvYlqElZmZkeupWsAPiTrqve51MiKt2JZMZUgmJbJ5P9yDchnizkOm
 7c+SlxQpyHgnbDSN1eVIpywevy09EJSY45y/kkzlIPAAM/JHors9vrR2JuMVGItn/qdT/dB4Wye
 0cRSolfBvmjDt
X-Received: by 2002:a17:90b:274b:b0:3b5:aa21:c5e2 with SMTP id
 98e67ed59e1d1-3bbbb7c6b95mr23857788a91.49.1798643167738; 
 Wed, 30 Dec 2026 07:06:07 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bcdd41d7d7sm6319984a91.16.2026.12.30.07.06.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 07:06:07 -0800 (PST)
From: Abdul Wahid Khan <wahidzk0091@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
	qemu_oss@crudebyte.com,
	groug@kaod.org
Subject: Re: [PATCH v3 1/8] hw/9pfs: make FID type assignment atomic across
 yields
Date: Wed, 30 Dec 2026 20:36:01 +0530
Message-ID: <20261230150601.3818463-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1af9b2a21d327b9ccd2d7e562170015837e43aa0.1798454312.git.qemu_oss@crudebyte.com>
References: <1af9b2a21d327b9ccd2d7e562170015837e43aa0.1798454312.git.qemu_oss@crudebyte.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=wahidzk0091@gmail.com; helo=mail-pj1-x1030.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian,

The seekdir crash appears to be a consequence of the same unclaim bug rather than a separate issue.

On ed28ef47, On ed28ef47, unmodified apart from a debug print I tested two inputs that triggered the crash in 6 out of 100 and 10 out of 100 runs, respectively. After changing the rejected request to skip the unclaim, neither input crashed in 100 runs each.

Since ed28ef47 hasn't been merged yet, I don't think a confidential report is necessary in this case.

Regards,
Abdul Wahid Khan

