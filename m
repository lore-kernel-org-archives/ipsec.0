Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681578;
	b=xiWXOslADwVPebjXGteva5NBjewzdBHvLKaZwd2PU0BKbWHjoZGfvKfLAr35aXdr3e+u
	 n316mz+zcLDYx76YM1ttSseMbtY3dfhXApO59xf2k6mheKNnpM6FTiOWgHUXHwp2m53cP
	 dNAVrUsTVnYF9ogUhvWXyYUb4kCU598+eryPbL0TMEMF+UnbIcja9vVDBuw5ISwFv8QYp
	 mCVh6xQJosaGzkHp/t6ZSs/s3hZ8uXMwugfF9J0K3UK8QymME9kUm8TKSK2qBpCq0Q9TA
	 smnx6GRxYx9y+GrTBIDFfypamq0EXQz0dKvjWF6ZDjmvB6r3vbO+KU2RwhMIPbvFjTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2rKExSdMnXaeS9ntEASUJKOqobQGx9WxF3vJfqj9TtA=;
	b=u6GM/W8Q7UOzZYy1xmq1pUIjuMOFtPTfX5zThztPiDLtogkmNkmHKbuuKFikiixuaqsw
	 PtcWGj6NOm1GZW3A7dQwYPqTSxffmTS5qHxGVlioFxRs+P9LhBY/VBxaTblLD7hZOVoVG
	 IU7Y+QYYePaE8r/mXv2ebUPhg0xyyV+CSE4QoKsXzDLzmpxVWoRulin725iIA5nk7Fj2H
	 fT9inOyLkZP8Nw5imns2v8+vPBnW7pMgAWgaBAE71u5Y1KLjvjcCVzkZdVjWCCNMyJO/Y
	 +InMwVFH28BKoIn9DicWa1Mn8sYAb6WGWI2flbNgA1sfiQuUSEoVlSIbl4BoItGxkWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=KCWaNArW;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7D3606A33E
	for <ipsec@lists.linux.dev>; Mon,  7 Dec 2026 22:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7D3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=KCWaNArW
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so1884838a91.1
        for <ipsec@lists.linux.dev>; Mon, 07 Dec 2026 14:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796681577; x=1797286377; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2rKExSdMnXaeS9ntEASUJKOqobQGx9WxF3vJfqj9TtA=;
        b=KCWaNArWxBC1uyZvnVJomGmfZ2cdK2cOZpcFE8FzX6fY2mofPxxrZD2ulxXNBbv0gm
         XMJqrEC7yk1cTQCDkBKhOTm/jidwQm+/525QCJv1ia/kW3CtvVQgNgjwNOqgqNyFR5+T
         DJwA8/uhfTEuDlGD3Cykf191IaPrCcKjtB603bcZ4eQRZINZNMwFKfNWZ5QZD894o5q8
         A7672nXh8ZdiKSFtMmecRd2q2MM5gIS+9q7wP3ReExZu0FU8gQRjAgirYDH86UHhX6pI
         OMZd7DjPUiGaxbPdrnc4sFg5/fHO1vRVm+AFe+axVCr58L7X8p0zCoy3sB3lMjX0BYZs
         HR7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681577; x=1797286377;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2rKExSdMnXaeS9ntEASUJKOqobQGx9WxF3vJfqj9TtA=;
        b=WyfEqY7O0PGM3TeGpX4t8MqIwCtlUHXiAYs5j8W64hqvrCHkw8zgT/0DlrKDAH7sYn
         lxYiJrr+Gn/tMkQdmRQD2IsZyDZWOcg8UpzavPuJgzllVBIhBkny3Nu9PbhLqoLyhqjP
         HWvQx4YMRz5ktLNDfKQDDEuiqBq4Q/9egvcilfEx3sfL1XM4Jyg67lCIQLejC7pNNMYQ
         WFMd70u3a6JglRlVehoLRVr7+RX7dNB2F21Rt+n+spgvEpAEk/QsFyiISghHrXPyQERd
         Hp+OHxG53/pr1iZbrbwnQ5Ahkn3b7Fqg9gqJWiBn/hiWDdIk6htMSEs4f7DclgbC5BW8
         Wfzw==
X-Forwarded-Encrypted: i=1; AL+hErGyuhEYOT4rHcZrLraUFRj7xPI4XnAaMjO1120BvVmCEyvWQZYxrNfdyY3zRdKJvsT3SesUEw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEx5ZSf8O8ktrCRAhrBBJvF4T4nGo+y+X56nU7NFsFMsaFEogPX
	pcDbW1dWknuj4sPE9nCLZQmpkzsmouVjL0jXSDFl1v+WMEeWYOIl0/l7Yjp2cdWCZCifAz8QlC+
	S6Rvc85gMOtWNHW2zVAdrMu351aZZTexp2txeb78eFUeIF+h+I/9U
X-Gm-Gg: AZFdTZfqiKUwg/PrnjEH8ZDkBe7Q66zCkaFVzi4oFKllfKV8QEAe7hJZGkiWoZ6l0Rl
	XbIZiK7H6hjrUd+7oUTQWn9fgxNgQK0m4nl5pXl4cxkXTGkIQMlCrKJ9PqWZF/bVopY77U48AbJ
	9Twm5uCDp1wEvuTBxmp6uiiWJ5HpOkSKWgYlTLgUmGGOi2myz9W8lqzTBWNs1f9l4bBE637N6I9
	Dcy2WzRLbUnNWXFdfCBjRhJyoGWxe3XdAri0jflUrcLHLAgLb6fqYpUmNRNCBgAd/n7A1ICFB/U
	/SWhnRNIQ8nsqVS+obdQYjeCU9tqN+xBupZ9WI0aMpDJewZc/3gId72lkqwcUcuHQQTCYtkb4ad
	KP/O7euN2d8X9qQpeqqUlNE/QVmo=
X-Received: by 2002:a17:90b:384e:b0:3b0:dbc5:c56b with SMTP id 98e67ed59e1d1-3b5e053869cmr9889168a91.6.1796681576922;
        Mon, 07 Dec 2026 14:12:56 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84f7cc65esm90043a91.3.2026.12.07.14.12.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 14:12:56 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzkaller@googlegroups.com
Subject: [PATCH ipsec v2] xfrm: policy: avoid an undefined shift when testing the auth algorithm
Date: Mon,  7 Dec 2026 15:12:55 -0700
Message-ID: <d1012b09-c24e-4cbe-ae1f-754185cca905@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

xfrm_state_ok() tests the template's 32-bit aalgos mask with
1 << x->props.aalgo, but digest_null's ID, SADB_X_AALG_NULL, is 251.
A digest_null SA checked against a template that does not allow all
algorithms then triggers a UBSAN shift-out-of-bounds report.

Fix this by treating an ID that does not fit in the mask as not set,
as aalg_tmpl_set() in af_key.c does.

This changes what such a template accepts on some CPUs. The old result
was undefined and in practice depended on the CPU: x86 takes the shift
count modulo 32, so for digest_null it tested bit 27 of aalgos, which
names no algorithm. A template with aalgos set to ~0 but ealgos or
calgos restricted, installed with XFRM_MSG_NEWPOLICY or as a socket
policy, therefore admitted inbound digest_null SAs there; it now
refuses them, as af_key.c does. Templates that allow all algorithms
(all three masks ~0, as iproute2 and PF_KEY set them) do not reach
this test and are not affected.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
An AI coding assistant was used to write this patch; I reviewed and
tested the result.

v2: the commit message describes the change in behaviour, in place of
v1's "no functional change" note, which was wrong (Sashiko's review;
Steffen Klassert asked for it in the changelog). The note on the AI
coding assistant moves below the ---. The code is unchanged.

v1: https://lore.kernel.org/all/928a3d63-eb17-4192-8952-a9a74a89c5f9@mid.andrii.net/

Found with syzkaller (our own run, not syzbot).
Validated: reproduced on ipsec master with CONFIG_UBSAN_SHIFT, without
kernel changes or fault injection:

  UBSAN: shift-out-of-bounds in net/xfrm/xfrm_policy.c:3399:39
  shift exponent 251 is too large for 32-bit type 'int'

Tested in x86 KVM guests on ipsec master, two boots each, without and
with this patch:
- template with aalgos 0: UBSAN report before, none after; the packet
  is refused (XfrmInTmplMismatch) either way.
- template with aalgos ~0 and ealgos restricted: delivered before
  (with a UBSAN report), refused after, without one.
- template with all three masks ~0: delivered either way.
Not tested: other architectures. By their shift instructions, arm64
also takes the count modulo 32 (bit 27), while 32-bit ARM, PowerPC and
s390 give 0 and already refused these SAs; no build for them was
checked. tools/testing/selftests/net/xfrm_state.sh fails 9 of its 10
ICMP checks in our guest with and without this patch, line for line,
so it says nothing here; xfrm_policy.sh was not run.

History, from the pre-git tree [1]:
- 6c55c29fabc2 ("[IPSEC]: Add transform engine and AH
  implementation.", 2002) wrote the test, against a single algos mask;
  4a618fbe0113 ("[NET]: IPSEC updates.", 2002) split it into aalgos.
- 3bab27b68626 ("[IPSEC]: Clean up key manager algorithm handling.",
  2003) added digest_null and SADB_X_AALG_NULL = 251, a KAME value.
- af_key.c guarded its copy of the test in f398035f2dec ("[IPSEC]:
  Avoid undefined shift operation when testing algorithm ID", 2007).

ealgos is not tested here, so SERPENT (252) and TWOFISH (253) don't
hit this.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/tglx/history.git

 net/xfrm/xfrm_policy.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d4db9aa..b980d915a24a6 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -3396,7 +3396,9 @@ xfrm_state_ok(const struct xfrm_tmpl *tmpl, const struct xfrm_state *x,
 		(x->id.spi == tmpl->id.spi || !tmpl->id.spi) &&
 		(x->props.reqid == tmpl->reqid || !tmpl->reqid) &&
 		x->props.mode == tmpl->mode &&
-		(tmpl->allalgs || (tmpl->aalgos & (1<<x->props.aalgo)) ||
+		(tmpl->allalgs ||
+		 (x->props.aalgo < BITS_PER_TYPE(tmpl->aalgos) &&
+		  (tmpl->aalgos & (1U << x->props.aalgo))) ||
 		 !(xfrm_id_proto_match(tmpl->id.proto, IPSEC_PROTO_ANY))) &&
 		!(x->props.mode != XFRM_MODE_TRANSPORT &&
 		  xfrm_state_addr_cmp(tmpl, x, family)) &&

base-commit: 23e2765f3805a334b6b6dda454df2ff7b7cb1889
--
2.53.0

