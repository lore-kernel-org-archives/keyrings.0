Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528098;
	b=Q6OIXeDvqFQpolQJsiUCeHlPZr7wxZSivANFcQmbZlXAGCNZ3Vn8nzj/aStEIz8botgI
	 oHYOFeMBhp+bRIRHqVyeJMegPVCImZgJpxOh0H8DAX6Lu3NvczOnvlFT4ZzVoWyn2dN3D
	 Z3mezH27N2hd8tGa5pO7ZzARhvLjDKxJKtWuVkYV0zJOED3bpsY5ABKaBmlc3VloOk9wn
	 cxrP1ivI3N/LGi0dj8QUlugVbUlVHgaFGXK0Mr3rytLuPqtpAC7AWpjcKHq3bk10Mfcc9
	 qpsYeC82UsGFQRiyFu0DfO4am2ypW+3HFTWMULGcGLH0KPUteCdaidP8NJTHhzJTbUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528098;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Autocrypt:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=RnhsZ7eFdrPg7LI35UlZognLndt+kpwht9p+P2TBHs0=;
	b=42pjfnd6z1bcFnRMHAVSC5ZW9REntWL9Qjj4xH+g1vEr5qejdoWW1p9u3hASacRIsTPZ
	 M6ur4ZO/RrlF4WUUtJVue0DWSB8FlDhtV21xlhr2Afih4Kzb6L1Oc8Y6Y0fa0+bQyesoK
	 HcY95OHq1cdVk7AX9ttYBw153GHCLVpxyhhldzCs4gok0O/2aeckPv6Kb9ZXNsG2F7AaO
	 FfBWWkSBQuGwJrAR0Th6qZosY2vqa8pzp8PIbFzENj1IqZLmd9QB9YIkN2qHWpr3g7Yv5
	 pmSGlSq8yy7xv4cUE7ZWStXTjfcT+R12+NkUkX/AXHedznELCOFkz3gzgwU8zEBVGrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=idlXKlV3;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35BF606A685;
	Thu, 17 Dec 2026 17:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35BF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=idlXKlV3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797528094;
	bh=CWE2yg8TmNiWaL1Sarb43LQK35kxhBph2u0uVYruEuQ=;
	h=Message-ID:Subject:From:To:Date:From;
	b=idlXKlV3VHScMSUX63BdPMyLgMyODKsy4sXPA0zgmL+Tvl+cr1qTFpGFpOKBO3Thx
	 6K8x975C8Izu+RmzYGcQgT3xALzsZhV6PRoYJLBwwkW2jWwB0RHa/LABtRWPBAyQLm
	 1I+fLLdzFnF296vA3ZA8o6WKXdUJFwRq7MgN2mtI=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 72E151C0359;
	Thu, 17 Dec 2026 12:21:34 -0500 (EST)
Message-ID: <19188b11e2eb233e1c82ffc257677492403c1ff1.camel@HansenPartnership.com>
Subject: [PATCH] selftests: tpm2: fix wrong output directory
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: keyrings@vger.kernel.org, linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Date: Thu, 17 Dec 2026 12:21:33 -0500
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The current tests don't respect the make O=3D<dir> parameter for their
output logs.  This causes a failure if you're trying to run them from a
read only source directory with a writeable build directory because the
tests fail with a python error trying to open the log file for writing.
Fix this by putting the logs in the correct output directory.

Fixes: 721cb3c8bc88 ("selftests: tpm2: install python files")
Signed-off-by: James Bottomley <James.Bottomley@HansenPartnership.com>
---
 tools/testing/selftests/tpm2/tpm2_tests.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/tpm2/tpm2_tests.py b/tools/testing/sel=
ftests/tpm2/tpm2_tests.py
index ffe98b5c8d22..32ba07431074 100644
--- a/tools/testing/selftests/tpm2/tpm2_tests.py
+++ b/tools/testing/selftests/tpm2/tpm2_tests.py
@@ -237,7 +237,7 @@ class SmokeTest(unittest.TestCase):
=20
 class SpaceTest(unittest.TestCase):
     def setUp(self):
-        logging.basicConfig(filename=3D'SpaceTest.log', level=3Dlogging.DE=
BUG)
+        logging.basicConfig(filename=3Df"{os.environ['OUTPUT']}/SpaceTest.=
log", level=3Dlogging.DEBUG)
=20
     def test_make_two_spaces(self):
         log =3D logging.getLogger(__name__)
@@ -305,7 +305,7 @@ class SpaceTest(unittest.TestCase):
=20
 class AsyncTest(unittest.TestCase):
     def setUp(self):
-        logging.basicConfig(filename=3D'AsyncTest.log', level=3Dlogging.DE=
BUG)
+        logging.basicConfig(filename=3Df"{os.environ['OUTPUT']}/AsyncTest.=
log", level=3Dlogging.DEBUG)
=20
     def test_async(self):
         log =3D logging.getLogger(__name__)
--=20
2.51.3

