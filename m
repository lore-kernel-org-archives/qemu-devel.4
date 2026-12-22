Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B35E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Y+ktRRly
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg9j0-00089x-Jn; Tue, 22 Dec 2026 18:56:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ig-00085b-PX
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 18:56:38 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ib-0002fn-9d
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 18:56:35 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b8f6f6b224so12437867b3.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 15:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797983791; x=1798588591; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LvRH7gejgUJXbSXTHpBxIYFVVYuOah0GURMy3U1curw=;
 b=Y+ktRRlywOelc8F4kjL3QBjGFj2W5xlE7yfkj1wV171sAi9h7IL3sHEBacBR7xeAc+
 Hl913ZPNwH4dYaeQuuPfJ4rv2h7brOR/bNW/0nDE+bsacn/HmplAtSHnaz7sUgPBLKJD
 rpQ0Z2z1uFsqrw7nxrokk9CXaOGsdbjIQJt2QbvkKTOc9fOVCMNiQtgcUo3M7gcWqMrE
 puWT3tW5l+u/qfKZOAB+0+V8fFILOLdPBTBMop/tyy+PbJfCYDET4gYxF4SqHnd91kUD
 mHtbordAHL28yEVwFtaEesG3Z0RC9vG0ck03EVpIK+i4h0eK8aDC/ALjW+8SYTAfPV9J
 pwDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797983791; x=1798588591;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LvRH7gejgUJXbSXTHpBxIYFVVYuOah0GURMy3U1curw=;
 b=DYPYYFUzi4Jj1GD5Ibaf/C+Vp0JMLQzCqD2qoxqknMDAoiFoXR+NnE/j/4oTVRxCP8
 fsH2fQFky+3/AbYMF3HMkBgPDHlcN3v/XzQCwqJI8UtpUmzHPxvHKEvAFhbOHoxvzfaq
 ZHuVIzlP6gOxhcQTHAoI05w0ec9H/2l5+E2hZ0pFArXfWblecRISj72/hDLtzFSBCYz/
 aHu4mUjXgf8tmC29x5H5sUWw6OvjirOl10Rm7Yy1BNOiCqzI7xW5+hTf4FX7Luq/Z6bF
 9dKbm67rJQ64+OELwNBHNaTjiuzY9+I1QI3wsbYbRlIYdxpt36RvGf72gaDDWXVVKnxV
 Ay7w==
X-Gm-Message-State: AB4q+uEt0A44i/0tPbzwDAus81a64cnnqYzxnLiV7cY8dU3wcpOtCO0F
 LSTnU6timVjeOtNBSQraM6Y+SXusk3sOPNI3eDc1yknuvyYmmIKsQcZJBB5iLH5AaQc=
X-Gm-Gg: AZFdTZfq1sKSgrD4a+b0QiOXUTnfmdnlPOsEY2TDdCkcpl0S3BP1GvYikiC+Z6f4KSq
 Ug4L/kpHgooJpY04KW1x/q7XSQTV5go7gf/m7rhmiVrs1gOuRrC58vj0N7oXVms5cFhHP1vo3xg
 G1rarZqk5eYOqtR5OPpjfPoqaYDnB5TMBKOvLaSNOxOnzApOLDa96j2NkrvOXVsw9aLmn9HUriI
 NTmKXkCcOkNR6PGB9JQzbCctW5GzTWCspGQOdhP7dyu3LLrFIS9pVL7kjbVhe16irDl664Xw/5T
 hlYXRYvQdtwlJvmdB1TAaNJeCPpXPjWXsv6AraEKvmMub1LLMm9ZFD6ZIpC+NIBfrD3MyXDZ7mE
 IwBPx65QImXAuXFZVBaIYPOvP92STwKR/0LF8wWiX25JShZaqUmc95guEBroOTWOVli9pI+aDwt
 oUju+hzCArABmVj1DTAlXFVJn8cEpXy5tiIY7mrIeSt0eWDnfr5PviadTE2V3kUHvjNYfrAoXKN
 cOme9Mo7qydHteeoSjg98e4Uhp7ZQ23BI0c9h3FdnHJSNwsXyqtFauGkGX9ZKm3uKj0QmrJw78q
 FjI/R/yJz8DVncPloOFXkzM2xlZ5cdsxjcHy1lVl4LgemG+5HHj5D0JKFjo9cgik/shbMjk8g4k
 e3rbpfGYxcqyzLyhodbZhoSBystF00z+xNVRgN5N/hb6XNaBIr24=
X-Received: by 2002:a05:690c:a581:b0:8b9:10fa:3b01 with SMTP id
 00721157ae682-8b9193989cemr8044157b3.85.1797983791101; 
 Tue, 22 Dec 2026 15:56:31 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:378d:d973:2dfe:52ce])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e8949b64sm3929255d50.19.2026.12.22.15.56.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 15:56:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/9] hw/block/m25p80: Add Macronix MX25L12833F flash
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
In-Reply-To: <20261222012301.201324-5-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
 <20261222012301.201324-5-portias@oss.tenstorrent.com>
Date: Tue, 22 Dec 2026 17:56:11 -0600
Message-Id: <179798377160.625402.13168060586123342530.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1130.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

On Tue, 22 Dec 2026 11:22:56 +1000, Portia Stephens <portias@oss.tenstorrent.com> wrote:
> The MX25L12833F and MX25L12805D use the same JEDEC ID (0xc22018) but
> have different part names. Both are 16MiB devices, but the MX25L12833F
> also accepts 4K sector erases and 32K block erases [1].
> 
> Add the MX25L12833F which is used on the Atlantis evaluation board.
> 
> [1] https://www.macronix.com/Lists/Datasheet/Attachments/9273/MX25L12833F,%203V,%20128Mb,%20v1.1.pdf
> 
> [...]

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

