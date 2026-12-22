Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D1D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=beg5Otve
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg2AI-0007DO-Tj; Tue, 22 Dec 2026 10:52:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xg2AG-0007DC-L6
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:52:37 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xg2AE-0004Hl-1x
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 10:52:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797954729; bh=Az1RFlgIjiFYUfsewvrzASy6VeNC3LbcJnkjkfUmcLc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=beg5Otve7QbcWBZ/1LDbgjF6QN8CUJHRAPQI+k2lzWwFv3A0xnLT2Jf81TJm7BXz4
 0DqGjtRRnjw2ax2HpznNOZ9RChw5Jqs8vV1NgnSwQz8+zBfPVrMGdTDEzq1X/Z2w3/
 DSbMnMXamcOxKLwbzxL7+5TkopzKMphTTwC8uSec=
Received: from blackfin.pond.sub.org
 (p200300d36f48e600030f207ad144a0d1.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f48:e600:30f:207a:d144:a0d1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 76DDD20B1C;
 Tue, 22 Dec 2026 16:52:09 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 4989A21E683A; Tue, 22 Dec 2026 16:52:28 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Oscar Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org,  Patrick Leis <venture@google.com>,
 emmanuel.blot@free.fr, Patrick Venture <venture@google.com>, Hao Wu
 <wuhaotsh@google.com>, Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?=
 <philmd@linaro.org>, Corey Minyard <cminyard@mvista.com>
Subject: Re: [PATCH] hw/i2c: pca954x: do not overwrite DeviceState::id in
 realize
In-Reply-To: <CAHDi9to23FmjgpFRoRztBEiZE7UTEmOERz0pbAjBOxytqBNGtg@mail.gmail.com>
References: <20261222-pca954x-id-leak-v1-1-23a982a0e96b@gmail.com>
 <871p79y8vw.fsf@pond.sub.org>
 <CAHDi9to23FmjgpFRoRztBEiZE7UTEmOERz0pbAjBOxytqBNGtg@mail.gmail.com>
Date: Tue, 22 Dec 2026 16:52:28 +0100
Message-ID: <874ic5tirn.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a01:4f8:13b:3ad0:1::3;
 envelope-from=armbru@pond.sub.org; helo=oxygen.pond.sub.org
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> writes:

> Hi Markus
>
> Thanks for the review :)
>
> Looking closer at the git history, the "name" property and the d->id
> override were actually introduced in commit 29770e09e4c8 ("hw/i2c:
> Enable an id for the pca954x devices", which is also the commit my
> Fixes tag should reference instead of 065177eeceff) as a custom way to
> distinguish multiple pca954x instances behind a bus instead of using
> the standard qdev "id" property.
>
> I checked the tree and found no boards, tests, or documentation in docs/
> using "name" on pca9546/pca9548. Since it unconditionally overwrote
> DeviceState::id leaking the user-provided ID and breaking standard id=3D
> lookup whenever instantiated via -device or device_add, dropping it
> directly seemed reasonable.

I'm inclined to agree.

I'm cc'ing author and reviewers of 29770e09e4c8.  Let's give these folks
a chance to chime in before we continue.

> If you think we should document its removal for external users, I can
> send a v2 adding an entry to docs/about/removed-features.rst
> (and fixing the Fixes: tag).
>
> https://lore.kernel.org/qemu-devel/20230322172136.48010-1-venture@google.=
com/
>
> Best regards,
> Alejandro Lucero
>
> El mar, 22 dic 2026 a la(s) 3:14=E2=80=AFa.m., Markus Armbruster
> (armbru@pond.sub.org) escribi=C3=B3:
>>
>> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> writes:
>>
>> > DeviceState::id is owned by qdev_set_id() and freed in device_finalize=
().
>> > Overwriting d->id unconditionally in pca954x_realize() leaks the
>>
>> Owww!
>>
>> > previously allocated ID string whenever the device is instantiated via
>> > -device or device_add with an explicit id, and breaks QOM/qdev ID
>> > lookup.
>> >
>> > Drop the manual d->id assignment along with the unused "name" property.
>>
>> The property is part of the external interface, which makes this an
>> incompatible change.  Do we care?  Do we need a release note?
>>
>> > Fixes: 065177eeceff ("hw/i2c: add pca954x i2c-mux switch")
>> > Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.=
com>
>> > ---
>> >  hw/i2c/i2c_mux_pca954x.c | 15 ---------------
>> >  1 file changed, 15 deletions(-)
>> >
>> > diff --git a/hw/i2c/i2c_mux_pca954x.c b/hw/i2c/i2c_mux_pca954x.c
>> > index 597e57d99a..5c517a9ac8 100644
>> > --- a/hw/i2c/i2c_mux_pca954x.c
>> > +++ b/hw/i2c/i2c_mux_pca954x.c
>> > @@ -27,7 +27,6 @@
>> >  #include "hw/i2c/smbus_slave.h"
>> >  #include "hw/core/irq.h"
>> >  #include "hw/core/qdev.h"
>> > -#include "hw/core/qdev-properties.h"
>> >  #include "migration/vmstate.h"
>> >  #include "qemu/log.h"
>> >  #include "qemu/queue.h"
>> > @@ -56,8 +55,6 @@ typedef struct Pca954xState {
>> >
>> >      bool enabled[PCA9548_CHANNEL_COUNT];
>> >      I2CBus *bus[PCA9548_CHANNEL_COUNT];
>> > -
>> > -    char *name;
>> >  } Pca954xState;
>> >
>> >  /*
>> > @@ -240,12 +237,6 @@ static void pca954x_realize(DeviceState *dev, Err=
or **errp)
>> >  {
>> >      Pca954xState *s =3D PCA954X(dev);
>> >      Pca954xClass *c =3D PCA954X_GET_CLASS(dev);
>> > -    DeviceState *d =3D DEVICE(s);
>> > -    if (s->name) {
>> > -        d->id =3D g_strdup(s->name);
>> > -    } else {
>> > -        d->id =3D g_strdup_printf("pca954x[%x]", s->parent.i2c.addres=
s);
>> > -    }
>> >
>> >      if (c->has_irq) {
>> >          /* One INTn input per channel, plus the shared INT output. */
>> > @@ -293,10 +284,6 @@ static const VMStateDescription vmstate_pca954x =
=3D {
>> >      },
>> >  };
>> >
>> > -static const Property pca954x_props[] =3D {
>> > -    DEFINE_PROP_STRING("name", Pca954xState, name),
>> > -};
>> > -
>> >  static void pca954x_class_init(ObjectClass *klass, const void *data)
>> >  {
>> >      I2CSlaveClass *sc =3D I2C_SLAVE_CLASS(klass);
>> > @@ -314,8 +301,6 @@ static void pca954x_class_init(ObjectClass *klass,=
 const void *data)
>> >
>> >      k->write_data =3D pca954x_write_data;
>> >      k->receive_byte =3D pca954x_read_byte;
>> > -
>> > -    device_class_set_props(dc, pca954x_props);
>> >  }
>> >
>> >  static const TypeInfo pca954x_info[] =3D {
>>
>> Patch appears to do what the commit message says.
>>
>> >
>> > ---
>> > base-commit: 34357643d9e3df619d5b087dad8220b785fc0eed
>> > change-id: 20261222-pca954x-id-leak-76f87a53e9f3
>> >
>> > Best regards,
>> > --
>> > Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

