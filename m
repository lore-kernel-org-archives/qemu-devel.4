Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B509606A31F
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 21:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pilus.me.uk header.i=@pilus.me.uk header.a=rsa-sha256 header.s=google header.b=b6I+/1oA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhwEX-000110-2W; Sun, 27 Dec 2026 16:56:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <slav@pilus.me.uk>) id 1xhvFN-0000JS-2t
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 15:53:41 -0500
Received: from mail-oi1-x22c.google.com ([2607:f8b0:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <slav@pilus.me.uk>) id 1xhvFL-0006r5-Ct
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 15:53:40 -0500
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-592fe8f457cso217844b6e.0
 for <qemu-devel@nongnu.org>; Sun, 27 Dec 2026 12:53:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798404817; cv=none;
 d=google.com; s=arc-20260327;
 b=l5B6vQrt3/tqdrj57yTe0jrOctWnJnnTsk5H5KDs5t8J1bPFmHbupDe4UI2J1Stxd7
 mCGBQJqor/aRYibMnrzTDxZanBjjft8gCF3JXnjH3vsOoUJVGRNkOOcWGIJgdIcr9G05
 dLCIX1CYux/kaVglbWcNEnjbGilwdDm9IL3PDHoVC3SXbd/uDsdveyiI2Qi/bhZ7bf++
 Fayzmg54DLu218Zx0JLN+uEBsc6Zz74dJkSF8Mubvom9ytLdVQ/7aWmD/dl5En/FHDPs
 wtDJRAEyTzvz0azWS8BDWo6o3X+ITZAe+lajhk1ruXttpRj9p9rbkVpade2dtC8EvKRG
 4yBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Z0Ad4uDQb+50+KFlsPuvbySN2RQKNimhUzw7+yF8FPQ=;
 fh=8DZubCoVsTNw+S/B0HoWHBgqlXwgDJv9UcjP1kkT7pI=;
 b=ji9qlafAp4mTe2tNPxPeDQgSbThEt5r4OmWSmIYDfOriHYLHHOYDBSnRhkf5dcrYLj
 Ueqq/uq42W+1knMVyaE+MHp3nPITmpfXHhXLpDIwXupMLw9dYVXa+EhFeEN60RUJlu9W
 7wg0UIAYTNERWSmLCzBhiSqIe4KdByOJ6dZcQQ33uZLXellc/R5XokKRi/zy3Mm7F9Kf
 /pOglyzJLK49ZKXpvW7Y8Cv6OuLmyXN6+/96EcxIjWXNw9l8EKtTtpElPi6wFsYOmDjx
 /HpgrtR9rHJGRcDeDt4qQIjkRtHRaTZJ0+loXgS/jya0Arrmn13vTLMmzrCpPCx+l39C
 tzAw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pilus.me.uk; s=google; t=1798404817; x=1799009617; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z0Ad4uDQb+50+KFlsPuvbySN2RQKNimhUzw7+yF8FPQ=;
 b=b6I+/1oAykY7edKyI537qZbHtP+UBjD0SY+IRpQxp4zaL8i2XWDpKZ4HBxayrsxzpg
 xr1ydjDqRVsycM0Z2C5/ICMSR/UO+k54IEzwNCpqqTD1zn3HctYGRUAjrBmc3o9QOQPh
 qAnKNpPVd7DAl95D515QK8B1Jg6qYpPOczSEzmLTG+7MtaRq2QknKe5WC8i5MZThxW4W
 3XkiZph3kCigavouaDacAjWBN79ucFJvNPOdfemccSGTKOWLXm/1v6l99yDuDMYyZW6y
 EBDfgOS79nqEvYf08/2RSx4NKQrBSU7E9yuTV8oMqeeGL/snNGs8KTd2Si0BiX3fTn3C
 g8kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798404817; x=1799009617;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Z0Ad4uDQb+50+KFlsPuvbySN2RQKNimhUzw7+yF8FPQ=;
 b=HfXxAw8jkEAmVVYrUikkdIDSVpazv0DGmsw+C8kNU7RKPbXKY+FHe3f+HhvYdTkA0c
 icwQM2aBpBIYJhhZvkyu1B5qp9+5AbRJjJJdgsSrYS6si+dv+ddNzy0Eg+RCqWAlSvD+
 znlLqYfmLu0303Ij9+NrpguKQlossGCGo2Zu6b3KMT2gRgoR0TStk7Ea/k985J65WZW+
 47Tp2L7ynNHoYpbEukK4279Ux7qU62UMUy5a8AYFd/YlL1a/m8sgq8BHPpyWBScDwkyR
 V1yHKtBaKDq4+WWH20OI+PebXWdr1mOho82WvzQlKKESSgyJL6SiZMoq2vUtMzLkNlYL
 Cp5Q==
X-Gm-Message-State: AB4q+uE0QKh2Dg9HlnjDI0rWKFVRludHzwEUiRhOgep7QKxT5/dXgbTw
 GildQwz41btBLT82x6iQcZQqJ+LKciUrid9+UaYWr3Axv+qmPmdtCt0Ja1AiSP8LLg8ydhDTsYh
 duQCGnf+/ss1/TOKuEHtdt1SyzISEY7V4Gjg9DFwO+w==
X-Gm-Gg: AZFdTZdAb5nImx/OQK6zu6WHbRIFGujGf2/fGYDVQPv479cuR4I2IxnwIIgKPUQVsyg
 MTj7EUIx8rPQVF+PAHB12qYfJ7uXZKNJ/O4DWhsRXwntCCMxrnSpqZT0nWEifmT3AhNwQyysYco
 LeJgxbZXoyj5iSid9CoIk1ikoIK7NLNmAgFmG9zoffpunTCcERuwTtmq8LAiwjdVc9BRyIiEtzN
 ujHhwfLA96wtuozUunBBPkeaXFse3lDOfHK48jNxQQlNmEBbyV2BY1AVwmS3btu9IN4zW9BP7x/
 8E5F9Hb8G0RJEtg1N8GlIiFt56dzap2wC0t7hYuddDdQmBkomypDJK7otKu0ZfvJNS7rzr5PWe3
 u3fAi8g2MQoiR4akudDDXUqRQfYLjELGdibYqUvsSJhLo08NNfU9RKjkYnSk7f6i2ySfMdPTm5y
 t52kvOX8rJXM7JPEDn9vrlytHkbQxkeQlB0jWKNjIL5gU=
X-Received: by 2002:a05:6808:1384:b0:587:3c88:6deb with SMTP id
 5614622812f47-589a3a8b3camr15908093b6e.63.1798404817359; Sun, 27 Dec 2026
 12:53:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: slav pilus <slav@pilus.me.uk>
Date: Sun, 27 Dec 2026 20:53:26 +0000
X-Gm-Features: Aa3M54qNMRh276qSEUFAgl2-9UbVkz4jbAUdB0srusgIOZ5w5FKmsXhTso5Gkfc
Message-ID: <CANmFG9sKp6z5s8a3o8OM0RMESQ2mY8JZi-KpkObriC=Hsa9GdQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] target/riscv: Fix icount trigger exception PC
To: himanshu.chauhan@oss.qualcomm.com
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, palmer@dabbelt.com, 
 alistair.francis@wdc.com, liwei1518@gmail.com, 
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com, 
 chao.liu@processmission.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::22c;
 envelope-from=slav@pilus.me.uk; helo=mail-oi1-x22c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 27 Dec 2026 16:56:48 -0500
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 20:51:50 +0530, Himanshu Chauhan wrote:
> + riscv_itrigger_update_priv(env);

Hi Himanshu,

With this series applied to master (90f510207e), QEMU segfaults here if the
CPU has debug=off and sdtrig is not enabled, for example -cpu rv64,debug=off.
It happens at the first MRET to U-mode.

riscv_trigger_realize() is not called in that configuration, so env->tdata1
is NULL. env->num_triggers is still 2, the property default, so
riscv_itrigger_enabled() reads env->tdata1[0].

The bug itself is older than this series. Master has it since d55ea4cb4e
("target/riscv: add 'num-triggers' debug property"), but only with -icount,
because the call is conditional there. Now that the call is unconditional,
it also crashes without -icount.

Keeping num_triggers at 0 when the arrays are not allocated should fix both
cases. num-triggers=0 on the command line avoids the crash today.

I filed the details and a reproducer that needs no guest image here:
https://www.google.com/url?q=https://gitlab.com/qemu-project/qemu/-/work_items/5286&source=gmail&ust=1798491002014000&sa=E

I used an AI assistant to find the cause and write the reproducer, and I ran
the reproducer myself, with and without this series.

Thanks,
Slav

