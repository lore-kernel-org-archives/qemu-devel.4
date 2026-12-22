Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E141606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkixlBJX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfz2i-0002X3-Hw; Tue, 22 Dec 2026 07:32:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfz2b-0002WE-RZ
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 07:32:32 -0500
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfz2Z-0006UC-Pd
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 07:32:29 -0500
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c566eb60272so129736866b.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 04:32:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797942746; cv=none;
 d=google.com; s=arc-20260327;
 b=ipvnX6vESzbbkwlviHlJDD4hhWRWjZDJWD0lJttyMZHvhoZ+n4enLgPxbUAYd8ZTsE
 5+UWuqtufbKcM20zlz0BD8Vl7Qq6syNxBU40N7DbH3Xuofw4cC92uhoo5lyUNRHd5XOM
 FseP6TBVNzB6kzuzErBEJU59spgQwhxrUKAKvfNtPGb1vULqAG1FCkk3ABSddHsQTHiT
 ZlZryA4Zp4FMqEZit2vAWA5E1GU7gniD8yLv7E9FRzVDtZZIrbTPnInwdA4cmXSpjPg9
 0xFRM3G/StWb5bzKl4QxaaZ2o4iCahSCLxFKfvxwNHVnmHOANHpu+EnzcOl25/pA9Cqc
 aE1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=kRLKhY+goO9ovHaKAtHZ5Gs5pA5dNokkEckBaoGS6dg=;
 fh=CBZjuQq/f3NuEOsaT88VtgRPgjAJjDDmrXZijYplpf8=;
 b=MDAJNsvrQkyrgV/o6a0bBQYWm03CCyrB6fiYweZtFYDRjLVpbPs5SM9LiTUqas/V/U
 z7z6ZV1jZi3gvQSE73vtBrIM3NGn8px+dP/1NfeOYiJqCFP6spyy0u5rnh8HYl0+i9Rd
 QgOve9Kv1bj3QiINabJUCeN7Fx7efamkA23KCfuFoV0ieZ2sXzwkig6xdPUlkEzmrUUx
 OzLMlRoK/6bNrRkrurh+nYPC8yWl/44bns5cA+DYcHB4uiEJsGXj3z576to6n4y4ufKg
 BtoM8CPIsW9nXAFG+a/yeAiCT6StV64soJy3pCfGjtLn0NbzZjLti8hrvg2FT3AqW8Y5
 xfmA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797942746; x=1798547546; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kRLKhY+goO9ovHaKAtHZ5Gs5pA5dNokkEckBaoGS6dg=;
 b=HkixlBJXadX1B99vwQV73RD+5PwyAbCFaF0INrnAdP4zLnAQXdidXw2D8mzA1aswfU
 JP1+srEUjOst5GO6uVQ4eNOI64bhZY8tRASeYnaG6dEygHhPtX/eXf5t35Zk+aL1xlLt
 1tZA2mn4Sao/7Gv0Bk1bt8egNSXLISIAPdii5Kua2J9puG6HEjlx+eFTiWHWzGjmbe1K
 CHN4YS3svWu4DOBmpzzz3DT+7v+D2hum/x87i7CJOp83YCe2IjVnRV7t7z3ELdtQ7FEc
 j5ARJmoIN4THauFGBe15qzC7X43eiQJhKVy1s5NGIrU5rjVnalOEgcT4zI97sDr4iLhv
 bqHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942746; x=1798547546;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kRLKhY+goO9ovHaKAtHZ5Gs5pA5dNokkEckBaoGS6dg=;
 b=0TFC5VWhWnzxg5a6GkiLQGSZ+F22L+8W0cAmgGFlRbFakfYEgAiHssvlRxJ1KhluMi
 sWPbC0U8G03GIH2qMZ2PvwUy9lBBB4WcqfMbMJkeVq4RIIomQ6Z4YkeDiHgQ9b+wQfqq
 KdEcZ0+uWdTDbfKrLgtYFoQzzB1vefLD/OBNtjFVf0hRGBvTvGHMTh30ezMqbMknuzXg
 n3FoLhFPK+Q9i2aB8KWqwUHvhKEwEiDkBCZNg/AEKTnqd9KMMYG01n3YBEkHsAmnpvqN
 C3a9fqB86VfuL48lq0fVqjvmhbhiDLQZ7yOM2xvG+pX3CJ/bWc6WjInDtA7TIiwExDTn
 OQ4g==
X-Gm-Message-State: AB4q+uFnpxI3uzcn0YwgV0/jkxrkdn+OvKgWERszqlujwsRoAn5TJOYt
 mJr6tS7quUItaVmmD8w0fF+K/C8f/cldi2Z+1VSVMN6BJ5uioCSZdzqj9BZxXeL8kPETMh41klQ
 VFGlkQf5GTzRhIQxgTDhhahrJZyKthc8=
X-Gm-Gg: AZFdTZch+MAq7Eo7Cum/Nz2Krga/7s+Rhqo/zWWuVZEwr/Px0Iw63creh1Lx6ZQ5AZj
 lAiBdWy/0s436Allp07zkla6ttszrbPJW6Cdr6ANKRP5HUz5rHNOa6oK7Z4JQhDft5+SyCYHIG3
 q4PNEH7SzcegtyctxfeUuhuXi8YaminieswRY6Dlu2dp3ExJpAIXps3KTeK8gatuOt4oCQd9FFk
 IykebvWUtZmkVP7QqXROnjXXzBMiyHwrqwyVzeoZ3CCetFKUrQEtmy7ivYeXSBySffXg5KvR2UL
 EqNx/1auherdl5bojviGbuCtGGsM7KlZYH0EppR/m14iSoen3pTQRtXNW9uYZ26IE0sq181A6sY
 2vhxnnp0F1+KY2/3LPOq+hEjQw03+6XaXZkuBNblKIEQX/fjIyxiF9xW9aNY1r0PDpjBCwWzNTh
 yytKO4g8U8hnVim1h7+4GxTYZnovZ1paE=
X-Received: by 2002:a17:907:7294:b0:c59:9d34:64ac with SMTP id
 a640c23a62f3a-c59ea81a045mr131064066b.33.1797942745646; Tue, 22 Dec 2026
 04:32:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-pca954x-id-leak-v1-1-23a982a0e96b@gmail.com>
 <871p79y8vw.fsf@pond.sub.org>
In-Reply-To: <871p79y8vw.fsf@pond.sub.org>
From: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 22 Dec 2026 06:32:12 -0600
X-Gm-Features: Aa3M54qHEgyxqdfp42_qF6EHKiroFp9yJ0Qjrg73HOqP_oZANHlY88L8nRt0tvA
Message-ID: <CAHDi9to23FmjgpFRoRztBEiZE7UTEmOERz0pbAjBOxytqBNGtg@mail.gmail.com>
Subject: Re: [PATCH] hw/i2c: pca954x: do not overwrite DeviceState::id in
 realize
To: Markus Armbruster <armbru@pond.sub.org>
Cc: qemu-devel@nongnu.org, Patrick Leis <venture@google.com>,
 emmanuel.blot@free.fr
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62b.google.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Markus

Thanks for the review :)

Looking closer at the git history, the "name" property and the d->id
override were actually introduced in commit 29770e09e4c8 ("hw/i2c:
Enable an id for the pca954x devices", which is also the commit my
Fixes tag should reference instead of 065177eeceff) as a custom way to
distinguish multiple pca954x instances behind a bus instead of using
the standard qdev "id" property.

I checked the tree and found no boards, tests, or documentation in docs/
using "name" on pca9546/pca9548. Since it unconditionally overwrote
DeviceState::id leaking the user-provided ID and breaking standard id=3D
lookup whenever instantiated via -device or device_add, dropping it
directly seemed reasonable.

If you think we should document its removal for external users, I can
send a v2 adding an entry to docs/about/removed-features.rst
(and fixing the Fixes: tag).

https://lore.kernel.org/qemu-devel/20230322172136.48010-1-venture@google.co=
m/

Best regards,
Alejandro Lucero

El mar, 22 dic 2026 a la(s) 3:14=E2=80=AFa.m., Markus Armbruster
(armbru@pond.sub.org) escribi=C3=B3:
>
> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> writes:
>
> > DeviceState::id is owned by qdev_set_id() and freed in device_finalize(=
).
> > Overwriting d->id unconditionally in pca954x_realize() leaks the
>
> Owww!
>
> > previously allocated ID string whenever the device is instantiated via
> > -device or device_add with an explicit id, and breaks QOM/qdev ID
> > lookup.
> >
> > Drop the manual d->id assignment along with the unused "name" property.
>
> The property is part of the external interface, which makes this an
> incompatible change.  Do we care?  Do we need a release note?
>
> > Fixes: 065177eeceff ("hw/i2c: add pca954x i2c-mux switch")
> > Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.c=
om>
> > ---
> >  hw/i2c/i2c_mux_pca954x.c | 15 ---------------
> >  1 file changed, 15 deletions(-)
> >
> > diff --git a/hw/i2c/i2c_mux_pca954x.c b/hw/i2c/i2c_mux_pca954x.c
> > index 597e57d99a..5c517a9ac8 100644
> > --- a/hw/i2c/i2c_mux_pca954x.c
> > +++ b/hw/i2c/i2c_mux_pca954x.c
> > @@ -27,7 +27,6 @@
> >  #include "hw/i2c/smbus_slave.h"
> >  #include "hw/core/irq.h"
> >  #include "hw/core/qdev.h"
> > -#include "hw/core/qdev-properties.h"
> >  #include "migration/vmstate.h"
> >  #include "qemu/log.h"
> >  #include "qemu/queue.h"
> > @@ -56,8 +55,6 @@ typedef struct Pca954xState {
> >
> >      bool enabled[PCA9548_CHANNEL_COUNT];
> >      I2CBus *bus[PCA9548_CHANNEL_COUNT];
> > -
> > -    char *name;
> >  } Pca954xState;
> >
> >  /*
> > @@ -240,12 +237,6 @@ static void pca954x_realize(DeviceState *dev, Erro=
r **errp)
> >  {
> >      Pca954xState *s =3D PCA954X(dev);
> >      Pca954xClass *c =3D PCA954X_GET_CLASS(dev);
> > -    DeviceState *d =3D DEVICE(s);
> > -    if (s->name) {
> > -        d->id =3D g_strdup(s->name);
> > -    } else {
> > -        d->id =3D g_strdup_printf("pca954x[%x]", s->parent.i2c.address=
);
> > -    }
> >
> >      if (c->has_irq) {
> >          /* One INTn input per channel, plus the shared INT output. */
> > @@ -293,10 +284,6 @@ static const VMStateDescription vmstate_pca954x =
=3D {
> >      },
> >  };
> >
> > -static const Property pca954x_props[] =3D {
> > -    DEFINE_PROP_STRING("name", Pca954xState, name),
> > -};
> > -
> >  static void pca954x_class_init(ObjectClass *klass, const void *data)
> >  {
> >      I2CSlaveClass *sc =3D I2C_SLAVE_CLASS(klass);
> > @@ -314,8 +301,6 @@ static void pca954x_class_init(ObjectClass *klass, =
const void *data)
> >
> >      k->write_data =3D pca954x_write_data;
> >      k->receive_byte =3D pca954x_read_byte;
> > -
> > -    device_class_set_props(dc, pca954x_props);
> >  }
> >
> >  static const TypeInfo pca954x_info[] =3D {
>
> Patch appears to do what the commit message says.
>
> >
> > ---
> > base-commit: 34357643d9e3df619d5b087dad8220b785fc0eed
> > change-id: 20261222-pca954x-id-leak-76f87a53e9f3
> >
> > Best regards,
> > --
> > Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

