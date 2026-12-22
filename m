Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D08606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTte3mou
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoiK-0003aR-6Y; Mon, 21 Dec 2026 20:30:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfoiE-0003aE-6B
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:30:46 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfoi9-0000oV-7V
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:30:43 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f5a03b2257so2176225ad.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 17:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797903027; x=1798507827; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wHs0UosCU96SsqVsIMX/WCXeWCY0kmSx5I3js8rXMMo=;
 b=fTte3mouLnZdMRcLKAnrSJKZb+0L+yg9LwoOaGTuoOT+I6igXX9ce81+zvm93N/Xub
 oqWJb+dKCIVOmFmu35odARCmjOdOaS84CgQaTa54lvSiaqyMNdBZhgnplg8WIrXh1nJg
 YFGs5ec3O8uat9fEOn5jZLZ7HlAQ3NPC5V8EaXyHaetV1dVsP7NozI/cZhNwQb0w6GA3
 vuspmr4yrY/a77YQpGCdSvoVfu8zUsOVoGuiGa0/CPLi6Yk1Nx9oVxPSYx7kroQbIpmJ
 21T+TzMCEphppq6E+BfQG2UgajY46Mk6QRK4J2rMQLnmJWLwHpwRRhXtsQkWRLD1IVaA
 kBDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797903027; x=1798507827;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wHs0UosCU96SsqVsIMX/WCXeWCY0kmSx5I3js8rXMMo=;
 b=1QIOpKPmR2R5TgqEdnZtsyKAY3RwlAukl3m/Om98Yx56OwasBeos2igcZh3CqfUKGg
 /FSAKDJL0BR5mf2+EcT43c9o3iqazCsEENLOMdHAlpG9Ddp3cTWA3RrDC/3fqZaViqwm
 +LZC0PYCAocezKkG/5tCvnDYihXj1C8GpDTG2BgxzwZ3qmjb8UcprZhHaSXw1TQHm9aS
 U2OG6e8X/bzmolvjBaoRDhUpZVtJo22k8jGs+sneM2XW42ei9yrnwFTEQfXA6tllfUZg
 js11wuwOsY7s1su9vGQsxwwwxwX/NqInpTkHeG4WysFEQ5sh0LChHDbw9J1iAJ9jkg15
 Ynpg==
X-Gm-Message-State: AB4q+uHvDCsxdGEYYh51frZUx8LIYidaaYYhWqt2yXJqOi2ODntTWxSM
 bhjB24BNvY6xV232V/MemMIKrCViDdeROMii5nmEDFn0BiTL/L6Hw7mc
X-Gm-Gg: AZFdTZf1IQBmK9cMRou2AMZL6JSvUzSF7HP1XouzsRx218T5hy3R4BuVzFtTpuQqeTV
 6TTnPMMtmqfA6yUBn0Hj5+WnPTSGSWpNYCsstjEHTg+T1K5FMyx/EiCJfhy3d3r7guiXAbmHiir
 WD/AxHmiqJzRfU4pmXB/OZNyN9LDNDaBuxywEneqh+SJL3IFHKEXkrdYqNdcwTDVX7mGMlXhiwW
 lO1i66cZW4E+Ur7Ru7zuZW+k13gSHvfI3DJt5wORDB8Ivq0NkWrosP8FeUqhFJoHoNJAZQcvJZB
 P8KyAwIELdaMcJ32XsBbMxhE9IqYdjLDGrklX6j5qtLs8Wuy+usA2WZIoEJoT+t8eEKjluEtTTA
 mEbtVjLyxVDzGcBa/WPVVccJ6v1vVFn24C3qXVBVf2yp1t0DHz2wtpPwB1P6ws01mOYb8syDPRn
 hKzX3dUmR5hKE3xIHgCDxCRpH0fJpuTwEEyGre/6R3UWW72bmrAesNjDDfnp1PoO0nvymUJok8z
 B4rZAClBnO9t3N50y6Af2xVaz7akPjLkIj65X1hCq80zFw2zrGwG2bQo9fvLgeKktzXnc/+22hG
 AivzROdFfhuNrzNHGJiRCnPUfBGuBXtLRS97ae1DeRWgLuEzBeM2ZdN8GKvgAfz3UzansA/NpRf
 dgJvcxtjXXUIdi/67dD01sr+AzzMft3XN5tiyi07I2Zh6MZyTiKsr
X-Received: by 2002:a17:903:3202:b0:2ed:3d74:b640 with SMTP id
 d9443c01a7336-2f7723a1673mr3340275ad.59.1797903027114; 
 Mon, 21 Dec 2026 17:30:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f756f6f561sm21352475ad.20.2026.12.21.17.30.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:30:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 22 Dec 2026 01:30:17 +0000
Subject: [PATCH] hw/i2c: pca954x: do not overwrite DeviceState::id in realize
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-pca954x-id-leak-v1-1-23a982a0e96b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWvCuHsVsaiaMgjSIhLx7orld
 5LzX2DJMFkovQsMHWx5mR1C3wPVy7kjwa0zYIBpiIhiVbJI4tPNYiI5iizVeSaTiAodgXuthjS
 fX7Gqf9u9GUhtbwbu+wFtuB8KcwAAAA==
X-Change-ID: 20261222-pca954x-id-leak-76f87a53e9f3
To: qemu-devel@nongnu.org
Cc: Patrick Leis <venture@google.com>, emmanuel.blot@free.fr, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DeviceState::id is owned by qdev_set_id() and freed in device_finalize().
Overwriting d->id unconditionally in pca954x_realize() leaks the
previously allocated ID string whenever the device is instantiated via
-device or device_add with an explicit id, and breaks QOM/qdev ID
lookup.

Drop the manual d->id assignment along with the unused "name" property.

Fixes: 065177eeceff ("hw/i2c: add pca954x i2c-mux switch")
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/i2c_mux_pca954x.c | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/hw/i2c/i2c_mux_pca954x.c b/hw/i2c/i2c_mux_pca954x.c
index 597e57d99a..5c517a9ac8 100644
--- a/hw/i2c/i2c_mux_pca954x.c
+++ b/hw/i2c/i2c_mux_pca954x.c
@@ -27,7 +27,6 @@
 #include "hw/i2c/smbus_slave.h"
 #include "hw/core/irq.h"
 #include "hw/core/qdev.h"
-#include "hw/core/qdev-properties.h"
 #include "migration/vmstate.h"
 #include "qemu/log.h"
 #include "qemu/queue.h"
@@ -56,8 +55,6 @@ typedef struct Pca954xState {
 
     bool enabled[PCA9548_CHANNEL_COUNT];
     I2CBus *bus[PCA9548_CHANNEL_COUNT];
-
-    char *name;
 } Pca954xState;
 
 /*
@@ -240,12 +237,6 @@ static void pca954x_realize(DeviceState *dev, Error **errp)
 {
     Pca954xState *s = PCA954X(dev);
     Pca954xClass *c = PCA954X_GET_CLASS(dev);
-    DeviceState *d = DEVICE(s);
-    if (s->name) {
-        d->id = g_strdup(s->name);
-    } else {
-        d->id = g_strdup_printf("pca954x[%x]", s->parent.i2c.address);
-    }
 
     if (c->has_irq) {
         /* One INTn input per channel, plus the shared INT output. */
@@ -293,10 +284,6 @@ static const VMStateDescription vmstate_pca954x = {
     },
 };
 
-static const Property pca954x_props[] = {
-    DEFINE_PROP_STRING("name", Pca954xState, name),
-};
-
 static void pca954x_class_init(ObjectClass *klass, const void *data)
 {
     I2CSlaveClass *sc = I2C_SLAVE_CLASS(klass);
@@ -314,8 +301,6 @@ static void pca954x_class_init(ObjectClass *klass, const void *data)
 
     k->write_data = pca954x_write_data;
     k->receive_byte = pca954x_read_byte;
-
-    device_class_set_props(dc, pca954x_props);
 }
 
 static const TypeInfo pca954x_info[] = {

---
base-commit: 34357643d9e3df619d5b087dad8220b785fc0eed
change-id: 20261222-pca954x-id-leak-76f87a53e9f3

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


